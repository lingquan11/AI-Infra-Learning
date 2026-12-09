#pragma once

// Uniform signature for every SGEMM version: square n x n matrices,
// row-major, A / B / C are device pointers.
// Each version lives in its own file: src/kernels/<name>.cu
using SgemmFn = void (*)(int n, const float* A, const float* B, float* C);

struct KernelEntry {
    const char* name;
    SgemmFn fn;
};

// Function declarations, generated from the registry (kernel_list.inc).
#define KERNEL(name, fn) void fn(int n, const float* A, const float* B, float* C);
#include "kernels/kernel_list.inc"
#undef KERNEL

// The registry table is defined in main.cu from the same list.
extern const KernelEntry kKernels[];
extern const int kKernelCount;
