/*
 * ENSC 453 Lab 4 - Optimized GEMM Kernel for Alveo U50  (Vitis flow)
 *
 * Optimizations:
 *   1. Memory Coalescing  – burst-friendly sequential access with wide AXI
 *      configuration (num_read_outstanding, max_read/write_burst_length)
 *      to maximize off-chip memory bandwidth.
 *   2. Ping-Pong Buffering – three on-chip C-tile buffers rotated with
 *      modulo-3 scheduling so that load, compute, and store phases of
 *      consecutive tiles can overlap without data hazards.
 *
 * Computes C = alpha * A * B + beta * C  (GEMM)
 */

#include "mm.h"

/* ------------------------------------------------------------------ *
 *  Load a BS×BS tile from off-chip DRAM into an on-chip buffer.      *
 *  Sequential column traversal in the inner loop enables AXI bursts. *
 * ------------------------------------------------------------------ */
static void load_tile(float *src, float dst[BS][BS],
                      int row_off, int col_off, int nrows, int ncols)
{
    LOAD_I: for (int i = 0; i < BS; i++) {
        LOAD_J: for (int j = 0; j < BS; j++) {
            #pragma HLS PIPELINE II=1
            int r = row_off + i;
            int c = col_off + j;
            dst[i][j] = (r < nrows && c < ncols)
                            ? src[r * ncols + c] : 0.0f;
        }
    }
}

/* ------------------------------------------------------------------ *
 *  Store a BS×BS tile from on-chip buffer back to off-chip DRAM.     *
 * ------------------------------------------------------------------ */
static void store_tile(float *dst, float src[BS][BS],
                       int row_off, int col_off, int nrows, int ncols)
{
    STORE_I: for (int i = 0; i < BS; i++) {
        STORE_J: for (int j = 0; j < BS; j++) {
            #pragma HLS PIPELINE II=1
            int r = row_off + i;
            int c = col_off + j;
            if (r < nrows && c < ncols)
                dst[r * ncols + c] = src[i][j];
        }
    }
}

/* ------------------------------------------------------------------ *
 *  Load a C tile from DRAM and scale by beta (initialisation step).  *
 * ------------------------------------------------------------------ */
static void load_C_scale(float *C, float dst[BS][BS],
                         int row_off, int col_off,
                         int ni, int nj, float beta)
{
    LC_I: for (int i = 0; i < BS; i++) {
        LC_J: for (int j = 0; j < BS; j++) {
            #pragma HLS PIPELINE II=1
            int r = row_off + i;
            int c = col_off + j;
            dst[i][j] = (r < ni && c < nj)
                            ? C[r * nj + c] * beta : 0.0f;
        }
    }
}

/* ------------------------------------------------------------------ *
 *  Compute tile: C_buf += alpha * (A_buf × B_buf).                   *
 *  Full partition on A cols and B rows enables parallel MAC.          *
 * ------------------------------------------------------------------ */
static void compute_tile(float A[BS][BS], float B[BS][BS],
                         float C[BS][BS], float alpha)
{
    #pragma HLS ARRAY_PARTITION variable=A dim=2 complete
    #pragma HLS ARRAY_PARTITION variable=B dim=1 complete

    COMP_I: for (int i = 0; i < BS; i++) {
        COMP_J: for (int j = 0; j < BS; j++) {
            #pragma HLS PIPELINE II=1
            float sum = 0.0f;
            COMP_K: for (int k = 0; k < BS; k++) {
                #pragma HLS UNROLL
                sum += A[i][k] * B[k][j];
            }
            C[i][j] += alpha * sum;
        }
    }
}

/* ================================================================== *
 *  Top-level kernel: C = alpha*A*B + beta*C                          *
 *  Uses ping-pong buffering across C tiles and burst AXI interfaces. *
 * ================================================================== */
extern "C" {
void kernel_gemm(float *C, float *A, float *B,
                 float alpha, float beta,
                 int ni, int nj, int nk)
{
    /* ---------- Memory coalescing: burst AXI configuration ---------- */
    #pragma HLS INTERFACE m_axi port=A offset=slave bundle=gmem0 depth=DEPTH_SIZE \
        num_read_outstanding=16 max_read_burst_length=64
    #pragma HLS INTERFACE m_axi port=B offset=slave bundle=gmem1 depth=DEPTH_SIZE \
        num_read_outstanding=16 max_read_burst_length=64
    #pragma HLS INTERFACE m_axi port=C offset=slave bundle=gmem2 depth=DEPTH_SIZE \
        num_read_outstanding=16 max_read_burst_length=64 \
        num_write_outstanding=16 max_write_burst_length=64

    #pragma HLS INTERFACE s_axilite port=A      bundle=control
    #pragma HLS INTERFACE s_axilite port=B      bundle=control
    #pragma HLS INTERFACE s_axilite port=C      bundle=control
    #pragma HLS INTERFACE s_axilite port=alpha  bundle=control
    #pragma HLS INTERFACE s_axilite port=beta   bundle=control
    #pragma HLS INTERFACE s_axilite port=ni     bundle=control
    #pragma HLS INTERFACE s_axilite port=nj     bundle=control
    #pragma HLS INTERFACE s_axilite port=nk     bundle=control
    #pragma HLS INTERFACE s_axilite port=return bundle=control

    /* ---------- Ping-pong: three C-tile buffers -------------------- */
    float buf_C0[BS][BS], buf_C1[BS][BS], buf_C2[BS][BS];

    /* Shared A/B tile buffers (reused every k-iteration) */
    float buf_A[BS][BS], buf_B[BS][BS];

    int num_ti = (ni + BS - 1) / BS;
    int num_tj = (nj + BS - 1) / BS;
    int total  = num_ti * num_tj;

    /*
     * Pipeline loop: iterate over (total + 2) steps so that every tile
     * passes through load → compute → store across three consecutive
     * iterations using different buffers (modulo-3 rotation).
     */
    PIPELINE_LOOP: for (int t = 0; t < total + 2; t++) {
        #pragma HLS loop_tripcount min=PP_TRIP_COUNT max=PP_TRIP_COUNT

        bool do_load  = (t < total);
        bool do_comp  = (t >= 1 && (t - 1) < total);
        bool do_store = (t >= 2 && (t - 2) < total);

        int li = 0, lj = 0, ci = 0, cj = 0, si = 0, sj = 0;
        if (do_load)  { li = ((t)     / num_tj) * BS; lj = ((t)     % num_tj) * BS; }
        if (do_comp)  { ci = ((t - 1) / num_tj) * BS; cj = ((t - 1) % num_tj) * BS; }
        if (do_store) { si = ((t - 2) / num_tj) * BS; sj = ((t - 2) % num_tj) * BS; }

        switch (t % 3) {
        /* ---- rotation 0: load→C0, compute→C2, store→C1 ----------- */
        case 0:
            if (do_load)
                load_C_scale(C, buf_C0, li, lj, ni, nj, beta);

            if (do_comp) {
                ACCUM_K0: for (int k = 0; k < nk; k += BS) {
                    #pragma HLS loop_tripcount min=K_TRIP_COUNT max=K_TRIP_COUNT
                    load_tile(A, buf_A, ci, k, ni, nk);
                    load_tile(B, buf_B, k, cj, nk, nj);
                    compute_tile(buf_A, buf_B, buf_C2, alpha);
                }
            }

            if (do_store)
                store_tile(C, buf_C1, si, sj, ni, nj);
            break;

        /* ---- rotation 1: load→C1, compute→C0, store→C2 ----------- */
        case 1:
            if (do_load)
                load_C_scale(C, buf_C1, li, lj, ni, nj, beta);

            if (do_comp) {
                ACCUM_K1: for (int k = 0; k < nk; k += BS) {
                    #pragma HLS loop_tripcount min=K_TRIP_COUNT max=K_TRIP_COUNT
                    load_tile(A, buf_A, ci, k, ni, nk);
                    load_tile(B, buf_B, k, cj, nk, nj);
                    compute_tile(buf_A, buf_B, buf_C0, alpha);
                }
            }

            if (do_store)
                store_tile(C, buf_C2, si, sj, ni, nj);
            break;

        /* ---- rotation 2: load→C2, compute→C1, store→C0 ----------- */
        case 2:
            if (do_load)
                load_C_scale(C, buf_C2, li, lj, ni, nj, beta);

            if (do_comp) {
                ACCUM_K2: for (int k = 0; k < nk; k += BS) {
                    #pragma HLS loop_tripcount min=K_TRIP_COUNT max=K_TRIP_COUNT
                    load_tile(A, buf_A, ci, k, ni, nk);
                    load_tile(B, buf_B, k, cj, nk, nj);
                    compute_tile(buf_A, buf_B, buf_C1, alpha);
                }
            }

            if (do_store)
                store_tile(C, buf_C0, si, sj, ni, nj);
            break;
        }
    }
}
}
