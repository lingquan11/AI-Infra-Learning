#include "kernels.h"

#include <cublas_v2.h>
#include <cstdio>
#include <cstdlib>

#define CUBLAS_CHECK(call)                                                     \
    do {                                                                       \
        cublasStatus_t st = (call);                                            \
        if (st != CUBLAS_STATUS_SUCCESS) {                                     \
            fprintf(stderr, "cuBLAS error %d at %s:%d\n", (int)st, __FILE__,  \
                    __LINE__);                                                 \
            exit(EXIT_FAILURE);                                                \
        }                                                                      \
    } while (0)

void sgemm_cublas(int n, const float* A, const float* B, float* C) {
    // One handle for the whole process; creating it per call would
    // dominate the timing of small matrices.
    static cublasHandle_t handle = nullptr;
    if (handle == nullptr) {
        CUBLAS_CHECK(cublasCreate(&handle));
    }
    const float alpha = 1.0f;
    const float beta = 0.0f;
    // cuBLAS is column-major: swapping A and B here computes
    // C = A * B for row-major matrices.
    CUBLAS_CHECK(cublasSgemm(handle, CUBLAS_OP_N, CUBLAS_OP_N, n, n, n, &alpha,
                             B, n, A, n, &beta, C, n));
}
