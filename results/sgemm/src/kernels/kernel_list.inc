// Registry: one line per SGEMM version.
// To add a version: (1) add src/kernels/<name>.cu implementing the function,
// (2) add one KERNEL line here. Nothing else needs to change.
KERNEL(cublas, sgemm_cublas)
KERNEL(empty, sgemm_empty)
