# 环境记录 — C1-H01

- 显卡：NVIDIA GeForce RTX 5060 Laptop GPU（8 GB，nvidia-smi 显示 8151 MiB）
- 系统：WSL2 / Ubuntu 26.04.1 LTS
- CUDA Toolkit：13.5（NVIDIA Ubuntu 26.04 软件源安装 cuda-toolkit-13-5；驱动 KMD 621.24，最高支持 CUDA 13.5）
- 记录日期：2026-12-08 19:22 PST

## nvidia-smi

```text
$ nvidia-smi
Tue Dec  8 19:22:49 2026       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 620.73.02              KMD Version: 621.24        CUDA UMD Version: 13.5     |
+-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce RTX 5060 ...    On  |   00000000:02:00.0 Off |                  N/A |
| N/A   42C    P8              3W /   20W |      21MiB /   8151MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+
```

## nvcc -V

```text
$ nvcc -V
nvcc: NVIDIA (R) Cuda compiler driver
Copyright (c) 2005-2026 NVIDIA Corporation
Built on Mon_Oct_12_19:25:48_PDT_2026
Cuda compilation tools, release 13.5, V13.5.37
Build cuda_13.5.r13.5/compiler.39125733_0
```

## ncu --version

```text
$ ncu --version
NVIDIA (R) Nsight Compute Command Line Profiler
Copyright (c) 2018-2026 NVIDIA Corporation
Version 2026.4.0.0 (build 39012641) (public-release)
```

## cmake --version

```text
$ cmake --version
cmake version 4.2.3

CMake suite maintained and supported by Kitware (kitware.com/cmake).
```

## g++ --version

```text
$ g++ --version
g++ (Ubuntu 15.2.0-16ubuntu1) 15.2.0
Copyright (C) 2025 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

```

## ncu 指标验证（第5步）

最小程序：/tmp/c1h01/minimal.cu（SAXPY，N=1<<20，不入库），编译命令：nvcc -O2 -o /tmp/c1h01/minimal /tmp/c1h01/minimal.cu
程序运行输出：y[0]=4.000000 y[N-1]=4.000000

```text
$ ncu --metrics sm__throughput.avg.pct_of_peak_sustained_elapsed /tmp/c1h01/minimal
==PROF== Connected to process 737 (/tmp/c1h01/minimal)
==PROF== Profiling "saxpy" - 0: 0%....50%....100% - 9 passes
y[0]=4.000000 y[N-1]=4.000000
==PROF== Disconnected from process 737
[737] minimal@127.0.0.1
  saxpy(int, float, float *, float *) (4096, 1, 1)x(256, 1, 1), Context 1, Stream 7, Device 0, CC 12.0
    Section: Command line profiler metrics
    ------------------------------------------------ ----------- ------------
    Metric Name                                      Metric Unit Metric Value
    ------------------------------------------------ ----------- ------------
    sm__throughput.avg.pct_of_peak_sustained_elapsed           %         1.84
    ------------------------------------------------ ----------- ------------

```

结果：sm__throughput.avg.pct_of_peak_sustained_elapsed = 1.84 %（数值，非 ERR_NVGPUCTRPERM）
