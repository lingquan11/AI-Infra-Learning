#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cuda_runtime.h>

#include "kernels.h"

#define KERNEL(name, fn) {#name, fn},
const KernelEntry kKernels[] = {
#include "kernels/kernel_list.inc"
};
#undef KERNEL
const int kKernelCount = (int)(sizeof(kKernels) / sizeof(kKernels[0]));

#define CUDA_CHECK(call)                                                       \
    do {                                                                       \
        cudaError_t err = (call);                                              \
        if (err != cudaSuccess) {                                              \
            fprintf(stderr, "CUDA error at %s:%d: %s\n", __FILE__, __LINE__,  \
                    cudaGetErrorString(err));                                  \
            exit(EXIT_FAILURE);                                                \
        }                                                                      \
    } while (0)

static void print_usage(const char* prog) {
    fprintf(stderr, "usage: %s <version> <n>\nversions:", prog);
    for (int i = 0; i < kKernelCount; ++i) {
        fprintf(stderr, " %s", kKernels[i].name);
    }
    fprintf(stderr, "\n");
}

int main(int argc, char** argv) {
    if (argc != 3) {
        print_usage(argv[0]);
        return EXIT_FAILURE;
    }
    SgemmFn fn = nullptr;
    for (int i = 0; i < kKernelCount; ++i) {
        if (strcmp(argv[1], kKernels[i].name) == 0) {
            fn = kKernels[i].fn;
            break;
        }
    }
    int n = atoi(argv[2]);
    if (fn == nullptr || n <= 0) {
        print_usage(argv[0]);
        return EXIT_FAILURE;
    }

    const size_t bytes = (size_t)n * n * sizeof(float);
    float* h_A = (float*)malloc(bytes);
    float* h_B = (float*)malloc(bytes);
    if (h_A == nullptr || h_B == nullptr) {
        fprintf(stderr, "host malloc failed for n = %d\n", n);
        return EXIT_FAILURE;
    }
    // Deterministic fill; correctness checking is C1-P02's job, not the skeleton's.
    for (size_t i = 0; i < (size_t)n * n; ++i) {
        h_A[i] = (float)(i % 97) * 0.01f;
        h_B[i] = (float)(i % 89) * 0.02f;
    }

    float *d_A = nullptr, *d_B = nullptr, *d_C = nullptr;
    CUDA_CHECK(cudaMalloc(&d_A, bytes));
    CUDA_CHECK(cudaMalloc(&d_B, bytes));
    CUDA_CHECK(cudaMalloc(&d_C, bytes));
    CUDA_CHECK(cudaMemcpy(d_A, h_A, bytes, cudaMemcpyHostToDevice));
    CUDA_CHECK(cudaMemcpy(d_B, h_B, bytes, cudaMemcpyHostToDevice));

    // Warmup (also surfaces launch errors before timing).
    fn(n, d_A, d_B, d_C);
    CUDA_CHECK(cudaGetLastError());
    CUDA_CHECK(cudaDeviceSynchronize());

    const int kRepeats = 3;
    cudaEvent_t start, stop;
    CUDA_CHECK(cudaEventCreate(&start));
    CUDA_CHECK(cudaEventCreate(&stop));
    CUDA_CHECK(cudaEventRecord(start));
    for (int i = 0; i < kRepeats; ++i) {
        fn(n, d_A, d_B, d_C);
    }
    CUDA_CHECK(cudaEventRecord(stop));
    CUDA_CHECK(cudaDeviceSynchronize());
    float ms = 0.0f;
    CUDA_CHECK(cudaEventElapsedTime(&ms, start, stop));

    printf("%s n=%d time_ms=%.3f (avg of %d)\n", argv[1], n, ms / kRepeats,
           kRepeats);

    CUDA_CHECK(cudaEventDestroy(start));
    CUDA_CHECK(cudaEventDestroy(stop));
    CUDA_CHECK(cudaFree(d_A));
    CUDA_CHECK(cudaFree(d_B));
    CUDA_CHECK(cudaFree(d_C));
    free(h_A);
    free(h_B);
    return 0;
}
