# 1 "/local-scratch/localhome/kja56/Documents/Lab4-base-code/sw-emu/mm.cpp"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 375 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "/mnt/share/tools/Xilinx/Vitis_HLS/2020.2/common/technology/autopilot/etc/autopilot_ssdm_op.h" 1
# 158 "/mnt/share/tools/Xilinx/Vitis_HLS/2020.2/common/technology/autopilot/etc/autopilot_ssdm_op.h"
extern "C" {






    void _ssdm_op_IfRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_IfWrite(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_IfNbRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_IfNbWrite(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_IfCanRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_IfCanWrite(...) __attribute__ ((nothrow)) __attribute__((overloadable));


    void _ssdm_StreamRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_StreamWrite(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_StreamNbRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_StreamNbWrite(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_StreamCanRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_StreamCanWrite(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned _ssdm_StreamSize(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_ReadReq(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_Read(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_WriteReq(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_Write(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_NbReadReq(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    unsigned int __attribute__ ((bitwidth(1))) _ssdm_op_NbWriteReq(...) __attribute__ ((nothrow)) __attribute__((overloadable));




    void _ssdm_op_MemShiftRead(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_Wait(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_Poll(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_Return(...) __attribute__ ((nothrow)) __attribute__((overloadable));


    void _ssdm_op_SpecSynModule(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecTopModule(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecProcessDecl(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecProcessDef(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecPort(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecConnection(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecChannel(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecSensitive(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecModuleInst(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecPortMap(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecReset(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecPlatform(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecClockDomain(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecPowerDomain(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    int _ssdm_op_SpecRegionBegin(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    int _ssdm_op_SpecRegionEnd(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecLoopName(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecLoopTripCount(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    int _ssdm_op_SpecStateBegin(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    int _ssdm_op_SpecStateEnd(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecInterface(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecPipeline(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecDataflowPipeline(...) __attribute__ ((nothrow)) __attribute__((overloadable));


    void _ssdm_op_SpecLatency(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecParallel(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecProtocol(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecOccurrence(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecResource(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecResourceLimit(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecCHCore(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecFUCore(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecIFCore(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecIPCore(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecKeepValue(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecMemCore(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecExt(...) __attribute__ ((nothrow)) __attribute__((overloadable));




    void _ssdm_SpecArrayDimSize(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_RegionBegin(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_RegionEnd(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_Unroll(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_UnrollRegion(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_InlineAll(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_InlineLoop(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_Inline(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_InlineSelf(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_InlineRegion(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_SpecArrayMap(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecArrayPartition(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecArrayReshape(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_SpecStream(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecStable(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecStableContent(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecBindPort(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecPipoDepth(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_SpecExpr(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecExprBalance(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_SpecDependence(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_SpecLoopMerge(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecLoopFlatten(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecLoopRewind(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_SpecFuncInstantiation(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecFuncBuffer(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecFuncExtract(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecConstant(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_DataPack(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_SpecDataPack(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void _ssdm_op_SpecBitsMap(...) __attribute__ ((nothrow)) __attribute__((overloadable));
    void _ssdm_op_SpecLicense(...) __attribute__ ((nothrow)) __attribute__((overloadable));

    void __xilinx_ip_top(...) __attribute__ ((nothrow)) __attribute__((overloadable));


}
# 2 "<built-in>" 2
# 1 "/local-scratch/localhome/kja56/Documents/Lab4-base-code/sw-emu/mm.cpp" 2
# 15 "/local-scratch/localhome/kja56/Documents/Lab4-base-code/sw-emu/mm.cpp"
# 1 "/local-scratch/localhome/kja56/Documents/Lab4-base-code/sw-emu/mm.h" 1
# 15 "/local-scratch/localhome/kja56/Documents/Lab4-base-code/sw-emu/mm.h"
extern "C" {


__attribute__((sdx_kernel("kernel_gemm", 0))) void kernel_gemm(float *C, float *A, float *B, float alpha, float beta,
                 int ni, int nj, int nk);


}
# 16 "/local-scratch/localhome/kja56/Documents/Lab4-base-code/sw-emu/mm.cpp" 2





static void load_tile(float *src, float dst[64][64],
                      int row_off, int col_off, int nrows, int ncols)
{
    LOAD_I: for (int i = 0; i < 64; i++) {
        LOAD_J: for (int j = 0; j < 64; j++) {
#pragma HLS PIPELINE II=1
 int r = row_off + i;
            int c = col_off + j;
            dst[i][j] = (r < nrows && c < ncols)
                            ? src[r * ncols + c] : 0.0f;
        }
    }
}




static void store_tile(float *dst, float src[64][64],
                       int row_off, int col_off, int nrows, int ncols)
{
    STORE_I: for (int i = 0; i < 64; i++) {
        STORE_J: for (int j = 0; j < 64; j++) {
#pragma HLS PIPELINE II=1
 int r = row_off + i;
            int c = col_off + j;
            if (r < nrows && c < ncols)
                dst[r * ncols + c] = src[i][j];
        }
    }
}




static void load_C_scale(float *C, float dst[64][64],
                         int row_off, int col_off,
                         int ni, int nj, float beta)
{
    LC_I: for (int i = 0; i < 64; i++) {
        LC_J: for (int j = 0; j < 64; j++) {
#pragma HLS PIPELINE II=1
 int r = row_off + i;
            int c = col_off + j;
            dst[i][j] = (r < ni && c < nj)
                            ? C[r * nj + c] * beta : 0.0f;
        }
    }
}





static void compute_tile(float A[64][64], float B[64][64],
                         float C[64][64], float alpha)
{
#pragma HLS ARRAY_PARTITION variable=A dim=2 complete
#pragma HLS ARRAY_PARTITION variable=B dim=1 complete

 COMP_I: for (int i = 0; i < 64; i++) {
        COMP_J: for (int j = 0; j < 64; j++) {
#pragma HLS PIPELINE II=1
 float sum = 0.0f;
            COMP_K: for (int k = 0; k < 64; k++) {
#pragma HLS UNROLL
 sum += A[i][k] * B[k][j];
            }
            C[i][j] += alpha * sum;
        }
    }
}





extern "C" {
__attribute__((sdx_kernel("kernel_gemm", 0))) void kernel_gemm(float *C, float *A, float *B,
                 float alpha, float beta,
                 int ni, int nj, int nk)
{
#pragma HLS TOP name=kernel_gemm
# 101 "/local-scratch/localhome/kja56/Documents/Lab4-base-code/sw-emu/mm.cpp"


#pragma HLS INTERFACE m_axi port=A offset=slave bundle=gmem0 depth=1024 num_read_outstanding=16 max_read_burst_length=64

#pragma HLS INTERFACE m_axi port=B offset=slave bundle=gmem1 depth=1024 num_read_outstanding=16 max_read_burst_length=64

#pragma HLS INTERFACE m_axi port=C offset=slave bundle=gmem2 depth=1024 num_read_outstanding=16 max_read_burst_length=64 num_write_outstanding=16 max_write_burst_length=64



#pragma HLS INTERFACE s_axilite port=A bundle=control
#pragma HLS INTERFACE s_axilite port=B bundle=control
#pragma HLS INTERFACE s_axilite port=C bundle=control
#pragma HLS INTERFACE s_axilite port=alpha bundle=control
#pragma HLS INTERFACE s_axilite port=beta bundle=control
#pragma HLS INTERFACE s_axilite port=ni bundle=control
#pragma HLS INTERFACE s_axilite port=nj bundle=control
#pragma HLS INTERFACE s_axilite port=nk bundle=control
#pragma HLS INTERFACE s_axilite port=return bundle=control


 float buf_C0[64][64], buf_C1[64][64], buf_C2[64][64];


    float buf_A[64][64], buf_B[64][64];

    int num_ti = (ni + 64 - 1) / 64;
    int num_tj = (nj + 64 - 1) / 64;
    int total = num_ti * num_tj;






    PIPELINE_LOOP: for (int t = 0; t < total + 2; t++) {
#pragma HLS loop_tripcount min=6 max=6

 bool do_load = (t < total);
        bool do_comp = (t >= 1 && (t - 1) < total);
        bool do_store = (t >= 2 && (t - 2) < total);

        int li = 0, lj = 0, ci = 0, cj = 0, si = 0, sj = 0;
        if (do_load) { li = ((t) / num_tj) * 64; lj = ((t) % num_tj) * 64; }
        if (do_comp) { ci = ((t - 1) / num_tj) * 64; cj = ((t - 1) % num_tj) * 64; }
        if (do_store) { si = ((t - 2) / num_tj) * 64; sj = ((t - 2) % num_tj) * 64; }

        switch (t % 3) {

        case 0:
            if (do_load)
                load_C_scale(C, buf_C0, li, lj, ni, nj, beta);

            if (do_comp) {
                ACCUM_K0: for (int k = 0; k < nk; k += 64) {
#pragma HLS loop_tripcount min=2 max=2
 load_tile(A, buf_A, ci, k, ni, nk);
                    load_tile(B, buf_B, k, cj, nk, nj);
                    compute_tile(buf_A, buf_B, buf_C2, alpha);
                }
            }

            if (do_store)
                store_tile(C, buf_C1, si, sj, ni, nj);
            break;


        case 1:
            if (do_load)
                load_C_scale(C, buf_C1, li, lj, ni, nj, beta);

            if (do_comp) {
                ACCUM_K1: for (int k = 0; k < nk; k += 64) {
#pragma HLS loop_tripcount min=2 max=2
 load_tile(A, buf_A, ci, k, ni, nk);
                    load_tile(B, buf_B, k, cj, nk, nj);
                    compute_tile(buf_A, buf_B, buf_C0, alpha);
                }
            }

            if (do_store)
                store_tile(C, buf_C2, si, sj, ni, nj);
            break;


        case 2:
            if (do_load)
                load_C_scale(C, buf_C2, li, lj, ni, nj, beta);

            if (do_comp) {
                ACCUM_K2: for (int k = 0; k < nk; k += 64) {
#pragma HLS loop_tripcount min=2 max=2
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
