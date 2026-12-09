# SGEMM skeleton (C1-H02)

Build and run:

```bash
./run.sh cublas 1024   # versions: see src/kernels/kernel_list.inc
```

Layout:

- `CMakeLists.txt` — CUDA arch 120, Release, links cuBLAS
- `src/main.cu` — argument parsing, memory, timing; builds the version
  registry from `kernel_list.inc`
- `src/kernels/<name>.cu` — one file per SGEMM version
- `src/kernels/kernel_list.inc` — the registry: one line per version

Adding a version takes exactly two changes: a new file in `src/kernels/`
and one `KERNEL(name, function)` line in `kernel_list.inc`.
The build picks the new file up by itself (glob with CONFIGURE_DEPENDS).

Correctness checking is not the skeleton's job; it arrives with C1-P02.
