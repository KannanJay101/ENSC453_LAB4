#ifndef MM_H
#define MM_H

#define NI   1024
#define NJ   1024
#define NK   1024
#define BS   64
#define MAX_N 1024

#define DEPTH_SIZE     1048576
#define PP_TRIP_COUNT  258
#define K_TRIP_COUNT   16

#ifdef __cplusplus
extern "C" {
#endif

void kernel_gemm(float *C, float *A, float *B, float alpha, float beta,
                 int ni, int nj, int nk);

#ifdef __cplusplus
}
#endif

#endif
