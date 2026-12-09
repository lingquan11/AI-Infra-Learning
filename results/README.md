# 学习成果

<!-- results:start -->
| # | 做了什么 | 结论 | 目录 |
|---|---|---|---|
| 01 | 读出 RTX 5060 Laptop 的硬件参数，手算理论峰值（C1-P01） | FP32 峰值 9.68–16.62 TFLOPS（官方 Boost 1455–2497 MHz）；显存带宽 384 GB/s，与官方一致 | [hw/rtx5060-laptop.md](hw/rtx5060-laptop.md) |
<!-- results:end -->

计划目录：

| 目录 | 内容 | 战役 |
|---|---|---|
| `env-check/`、`hw/` | 环境自检程序、RTX 5060 Laptop 硬件事实（工具读数） | C1-T01 |
| `sgemm/` | v1–v5 对比 cuBLAS 的阶梯表 + ncu 剖析 | C1 |
| `triton-kernels/` | Fused Softmax / RMSNorm + 带宽对比 | C2 |
| `flash-attn-fwd/` | FlashAttention-2 forward（Triton） | C3 |
| `nano-vllm-study/` | 源码剖析 + 换上自己的 FA2 的实测 | C4 |
| `distributed-from-scratch/` | DDP、ZeRO-1、TP、PP 的从零实现（单机 gloo） | C5 |

结论表格式见 [start/templates/results-readme.md](../start/templates/results-readme.md)。
