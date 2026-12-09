#include "kernels.h"

// Placeholder for the first hand-written kernel (to be filled from C1-P02).
// Intentionally computes nothing; it exists so the skeleton links, the
// registry has a non-cuBLAS entry, and the version can be selected and timed.
void sgemm_empty(int n, const float* A, const float* B, float* C) {
    (void)n;
    (void)A;
    (void)B;
    (void)C;
}
