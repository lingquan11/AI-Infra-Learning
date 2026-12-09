#include <cstdio>
#include <cuda_runtime.h>

int main() {
    cudaDeviceProp prop;
    cudaGetDeviceProperties(&prop, 0);

    printf("SM count: %d\n", prop.multiProcessorCount);
    printf("Shared mem per block: %zu KB\n", prop.sharedMemPerBlock / 1024);
    printf("Regs per SM: %d\n", prop.regsPerMultiprocessor);
    printf("L2 cache size: %.2f MB\n", prop.l2CacheSize / (1024.0 * 1024.0));
    printf("Warp size: %d\n", prop.warpSize);
    printf("Memory bus width: %d bit\n", prop.memoryBusWidth);

    int memClockKHz = 0;
    cudaDeviceGetAttribute(&memClockKHz, cudaDevAttrMemoryClockRate, 0);
    printf("Memory clock rate: %.2f MHz\n", memClockKHz / 1000.0);

    return 0;
}
