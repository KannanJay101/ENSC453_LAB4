#ifndef MM_H
#define MM_H

#define NI   4096
#define NJ   4096
#define NK   4096
#define BS   64
#define MAX_N 4096

#define DEPTH_SIZE     16777216
#define PP_TRIP_COUNT  4098
#define K_TRIP_COUNT   64

#ifdef __cplusplus
extern "C" {
#endif

void kernel_gemm(float *C, float *A, float *B, float alpha, float beta,
                 int ni, int nj, int nk);

#ifdef __cplusplus
}
#endif

#endif
