/*
 * ENSC 453 Lab 3 - GEMM Kernel for Alveo U50
 * C-sim config: 4096x4096 matrix, 64x64 buffer
 * Implements C = alpha*A*B + beta*C using load-compute-store tiled structure.
 */

 #include "mm_kernel.h"
 // TODO 1: Include <ap_int.h> or the wide bus header for 512-bit data types.
 // e.g., #include "ap_int.h" or the mars_wide_bus.h mentioned in the lab manual.
 
 // TODO 2: Define your vector width (W = 16 floats for 512-bit AXI) and a Parallel J factor (e.g., PJ = 16 or 32).
 
 // Load a BSxBS tile from off-chip DRAM into on-chip buffer.
 static void load_input_tile(float* global_ptr, float local_buff[BS][BS],
                             int row_offset, int col_offset, int max_row, int max_col)
 {
     // TODO 3: Widen the port! Cast global_ptr to a 512-bit pointer (e.g., ap_uint<512>*).
     // TODO 4: Change LOAD_LOOP_J to increment by W (e.g., j += 16) instead of j++.
     // TODO 5: Inside the loop, read one 512-bit chunk, unpack it into 16 floats, and write to local_buff[i][j ... j+15].
     LOAD_LOOP_I: for (int i = 0; i < BS; i++) {
         LOAD_LOOP_J: for (int j = 0; j < BS; j++) {
             #pragma HLS PIPELINE II=1
             int r = row_offset + i;
             int c = col_offset + j;
             local_buff[i][j] = (r < max_row && c < max_col) ? global_ptr[r * max_col + c] : 0.0f;
         }
     }
 }
 
 // Compute tile multiply: buff_C += alpha * (buff_A * buff_B). All data on-chip.
 static void compute_tile(float buff_A[BS][BS], float buff_B[BS][BS],
                          float buff_C[BS][BS], float alpha)
 {
     // TODO 6: THE DSP UNLOCKER. Partition buff_B on dim=1 (rows) to allow unrolling K.
     #pragma HLS ARRAY_PARTITION variable=buff_A dim=2 complete
     #pragma HLS ARRAY_PARTITION variable=buff_B dim=1 complete
     
     // TODO 7: Partition buff_C and buff_B on dim=2 (cols) cyclically by factor PJ to compute multiple outputs per cycle.
 
     COMPUTE_LOOP_I: for (int i = 0; i < BS; i++) {
         // TODO 8: Change this to step by PJ (j += PJ) and add an inner unrolled loop 'p' from 0 to PJ.
         COMPUTE_LOOP_J: for (int j = 0; j < BS; j++) {
             #pragma HLS PIPELINE II=1
             float sum = 0.0f;
             COMPUTE_LOOP_K: for (int k = 0; k < BS; k++) {
                 #pragma HLS UNROLL
                 sum += buff_A[i][k] * buff_B[k][j];
             }
             buff_C[i][j] += alpha * sum;
         }
     }
 }
 
 // Store a BSxBS tile from on-chip buffer to off-chip DRAM.
 static void store_output_tile(float* global_ptr, float local_buff[BS][BS],
                               int row_offset, int col_offset, int max_row, int max_col)
 {
     // TODO 9: Apply the same 512-bit widening logic here as in load_input_tile. Pack 16 floats into 512-bits before writing.
     STORE_LOOP_I: for (int i = 0; i < BS; i++) {
         STORE_LOOP_J: for (int j = 0; j < BS; j++) {
             #pragma HLS PIPELINE II=1
             int r = row_offset + i;
             int c = col_offset + j;
             if (r < max_row && c < max_col)
                 global_ptr[r * max_col + c] = local_buff[i][j];
         }
     }
 }
 
 // Top-level: C = alpha*A*B + beta*C. Iterates over tiles; each tile: init C, accumulate A*B, store.
 void kernel_gemm(float* C, float* A, float* B, float alpha, float beta, int ni, int nj, int nk)
 {
     // TODO 10: Add max_widen_bitwidth=512 to A, B, and C interfaces to tell HLS to use 512-bit AXI ports.
     // It's also good practice to put A, B, and C on separate bundles (gmem0, gmem1, gmem2) if possible to prevent port contention.
     #pragma HLS INTERFACE m_axi port=A offset=slave bundle=gmem0 depth=4194304
     #pragma HLS INTERFACE m_axi port=B offset=slave bundle=gmem1 depth=4194304
     #pragma HLS INTERFACE m_axi port=C offset=slave bundle=gmem0 depth=4194304
     #pragma HLS INTERFACE s_axilite port=alpha bundle=control
     #pragma HLS INTERFACE s_axilite port=beta bundle=control
     #pragma HLS INTERFACE s_axilite port=ni bundle=control
     #pragma HLS INTERFACE s_axilite port=nj bundle=control
     #pragma HLS INTERFACE s_axilite port=nk bundle=control
     #pragma HLS INTERFACE s_axilite port=return bundle=control
 
     // TODO 11: PING-PONG SETUP. Change buff_A and buff_B to have an extra dimension of size 2 (e.g., float buff_A[2][BS][BS]).
     // You must also apply the exact same #pragma HLS ARRAY_PARTITION directives here as you did in compute_tile.
     float buff_A[BS][BS];
     float buff_B[BS][BS];
     float buff_C[BS][BS];
 
     // Iterate over output tiles (i, j)
     TILE_LOOP_I: for (int i = 0; i < ni; i += BS) {
         #pragma HLS loop_tripcount min=64 max=64 avg=64
         TILE_LOOP_J: for (int j = 0; j < nj; j += BS) {
             #pragma HLS loop_tripcount min=64 max=64 avg=64
 
             // Step 1: Initialize C tile
             // TODO 12: Widen this initialization to 512-bit reads just like the load/store functions!
             INIT_LOOP_II: for (int ii = 0; ii < BS; ii++) {
                 INIT_LOOP_JJ: for (int jj = 0; jj < BS; jj++) {
                     #pragma HLS PIPELINE II=1
                     int r = i + ii;
                     int c = j + jj;
                     buff_C[ii][jj] = (r < ni && c < nj) ? (C[r * nj + c] * beta) : 0.0f;
                 }
             }
 
             // Step 2: Accumulate alpha * A * B over k dimension
             // TODO 13: MANUAL PING PONG IMPLEMENTATION (NO DATAFLOW PRAGMA)
             // 1. Pre-load the first tile (k=0) into buff_A[0] and buff_B[0].
             // 2. Loop k from BS to nk:
             //      a. Load the NEXT tile (k) into buff_[next].
             //      b. Compute the PREVIOUS tile (k-BS) using buff_[prev].
             //      c. Swap 'prev' and 'next' indices (0 and 1).
             // 3. After the loop, do one final compute for the very last loaded tile.
             TILE_LOOP_K: for (int k = 0; k < nk; k += BS) {
                 #pragma HLS loop_tripcount min=64 max=64 avg=64
                 load_input_tile(A, buff_A, i, k, ni, nk);
                 load_input_tile(B, buff_B, k, j, nk, nj);
                 compute_tile(buff_A, buff_B, buff_C, alpha);
             }
 
             // Step 3: Write result back to DRAM
             store_output_tile(C, buff_C, i, j, ni, nj);
         }
     }
 }