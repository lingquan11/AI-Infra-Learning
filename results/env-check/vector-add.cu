#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <cuda_runtime.h>

#define CUDA_CHECK(call)                                                     \
    do {                                                                     \
        cudaError_t err = (call);                                            \
        if (err != cudaSuccess) {                                            \
            fprintf(stderr, "CUDA error at %s:%d: %s\n", __FILE__, __LINE__, \
                    cudaGetErrorString(err));                                \
            exit(EXIT_FAILURE);                                              \
        }                                                                    \
    } while (0)

__global__ void vectorAdd(const float* A, const float* B, float* C, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) {
        C[i] = A[i] + B[i];
    }
}

void runVectorAdd(int n) {
    size_t bytes = static_cast<size_t>(n) * sizeof(float);

    // 1. 主机端分配内存并填充确定数据
    float* h_A = static_cast<float*>(malloc(bytes));
    float* h_B = static_cast<float*>(malloc(bytes));
    float* h_C = static_cast<float*>(malloc(bytes));
    if (!h_A || !h_B || !h_C) {
        fprintf(stderr, "Host malloc failed for n = %d\n", n);
        exit(EXIT_FAILURE);
    }

    for (int i = 0; i < n; ++i) {
        h_A[i] = static_cast<float>(i % 100) * 0.5f;
        h_B[i] = static_cast<float>(i % 50) * 0.25f;
    }

    // 2. 设备端分配显存
    float *d_A = nullptr, *d_B = nullptr, *d_C = nullptr;
    CUDA_CHECK(cudaMalloc(&d_A, bytes));
    CUDA_CHECK(cudaMalloc(&d_B, bytes));
    CUDA_CHECK(cudaMalloc(&d_C, bytes));

    // 3. A、B 从主机拷到设备
    CUDA_CHECK(cudaMemcpy(d_A, h_A, bytes, cudaMemcpyHostToDevice));
    CUDA_CHECK(cudaMemcpy(d_B, h_B, bytes, cudaMemcpyHostToDevice));

    // 4. 计算启动配置
    int blockSize = 256;
    int gridSize = (n + blockSize - 1) / blockSize;

    // 5. 启动核函数并同步查错
    vectorAdd<<<gridSize, blockSize>>>(d_A, d_B, d_C, n);
    CUDA_CHECK(cudaGetLastError());
    CUDA_CHECK(cudaDeviceSynchronize());

    // 6. C 从设备拷回主机
    CUDA_CHECK(cudaMemcpy(h_C, d_C, bytes, cudaMemcpyDeviceToHost));

    // 7. CPU 端逐元素校验
    bool passed = true;
    for (int i = 0; i < n; ++i) {
        float expected = h_A[i] + h_B[i];
        if (fabsf(h_C[i] - expected) > 1e-5f) {
            printf("n = %d: FAIL at index %d (got %f, expected %f)\n",
                   n, i, h_C[i], expected);
            passed = false;
            break;
        }
    }
    if (passed) {
        printf("n = %d: PASS\n", n);
    }

    // 8. 释放设备与主机内存
    CUDA_CHECK(cudaFree(d_A));
    CUDA_CHECK(cudaFree(d_B));
    CUDA_CHECK(cudaFree(d_C));
    free(h_A);
    free(h_B);
    free(h_C);
}

int main() {
    runVectorAdd(1 << 24);
    runVectorAdd(1000003);
    return 0;
}
