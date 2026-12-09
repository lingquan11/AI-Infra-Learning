# 硬件参数 — C1-P01 第 4 步

- 显卡：NVIDIA GeForce RTX 5060 Laptop GPU（8 GB）
- 记录日期：2026-12-09
- 文件名说明：任务卡原写 `results/hw/rtx5060ti.md`（按桌面版假设），本机是笔记本版，故本文件名为 `rtx5060-laptop.md`；任务卡由 Claude 归档时改正。
- device-info 来源：`results/env-check/device-info.cu`，2026-12-09 重新编译运行（`/usr/local/cuda/bin/nvcc -O2 -arch=sm_120`），退出码 0。

## device-info 原始输出

```text
SM count: 26
Shared mem per block: 48 KB
Regs per SM: 65536
L2 cache size: 32.00 MB
Warp size: 32
Memory bus width: 128 bit
Memory clock rate: 12001.00 MHz
```

## 理论 FP32 峰值（手算）

- 公式：FP32 峰值 (TFLOPS) = SM 数 × 每 SM 的 FP32 单元数 × 2 (FMA) × 核心频率 (GHz) / 1000
- 代入参数（修正后）：SM 数 = 26；每 SM 的 FP32 单元数 = 128（Blackwell 架构 sm_120，总计 3328 个 CUDA 核心）；核心频率 = 1455 MHz = 1.455 GHz（本机 50 W 功耗墙贴近官方 45 W 下限，取官方 Boost 范围 1455–2497 MHz 的底端作本机现实天花板）
- 计算结果：26 × 128 × 2 × 1.455 / 1000 = 9684.48 / 1000 ≈ 9.68 TFLOPS
- 备查：按官方 100 W 满血顶端 2497 MHz 算，规格天花板为 6656 × 2.497 / 1000 ≈ 16.62 TFLOPS；此前按驱动上报上限 3090 MHz 算得 20.57 TFLOPS，该频率仅为驱动理论上限而非实际 Boost，不作峰值口径。
- 与 NVIDIA 官方规格对照：架构参数与官方 3328 CUDA 核心（26 × 128）完全一致，但驱动上报的 3090 MHz 仅为理论上限而非实际 Boost；改按官方 Boost 范围（1455–2497 MHz）重算后，官方规格区间为 9.68–16.62 TFLOPS，本机受限于 50 W 功耗墙，现实满载峰值预计贴近底端 9.68 TFLOPS 一侧。

## 理论显存带宽（手算）

- 公式：显存带宽 (GB/s) = 显存位宽 (bit) / 8 × 显存频率 (GHz) × 2 (DDR)
- 代入参数：显存位宽 = 128 bit（= 16 Bytes）；显存频率 = 12001 MHz = 12.001 GHz；倍率 = 2（对应等效速率 24.002 Gbps）
- 计算结果：128 / 8 × 12.001 × 2 = 384.032 GB/s ≈ 384 GB/s
- 与 NVIDIA 官方规格对照：计算值 384.03 GB/s 与官方标称的 384 GB/s（等效 24 Gbps）完全吻合，验证了驱动上报的 12001 MHz 仍遵循 ×2 的 DDR 折算倍率。

## 核心频率来源（nvidia-smi 原始输出，2026-12-09 实测）

```text
$ nvidia-smi -q -d CLOCK（节选）
    Clocks
        Graphics                                       : 180 MHz
        SM                                             : 180 MHz
        Memory                                         : 405 MHz
    Max Clocks
        Graphics                                       : 3090 MHz
        SM                                             : 3090 MHz
        Memory                                         : 12001 MHz
$ nvidia-smi --query-gpu=name,clocks.max.graphics,clocks.max.memory,clocks.gr,clocks.mem,power.default_limit --format=csv
NVIDIA GeForce RTX 5060 Laptop GPU, 3090 MHz, 12001 MHz, 180 MHz, 405 MHz, 50.00 W
```

注：Clocks 一节是查询当下（空载）的实时值；Max Clocks 是驱动上报的上限。两者取哪个代入公式，由零醛判断。
