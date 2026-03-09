#ifndef MM_KERNEL_H
#define MM_KERNEL_H

#ifndef NI
#define NI 32
#endif
#ifndef NJ
#define NJ 32
#endif
#ifndef NK
#define NK 32
#endif
#ifndef BS
#define BS 16
#endif

#define MAX_N NI
//#define DEPTH_SIZE  1024

#define TILES_PER_DIM (MAX_N / BS)
#define PP_TRIP_COUNT  6
#define K_TRIP_COUNT   2

void kernel_gemm(float *C, float *A, float *B, float alpha, float beta,
                 int ni, int nj, int nk);

#endif
