# AI-Infra-Learning

From CUDA kernels to an LLM inference engine on a single RTX 5060 Laptop GPU: hand-written, profiled, reproducible.

在一张 RTX 5060 Laptop GPU 上，从 CUDA 算子一路做到 LLM 推理引擎：每一步都由我手写实现，用 profiler 验收，可以一键复现。

## 学习进度
<!-- progress:start -->
```
当前战役 C1 CUDA SGEMM 阶梯优化 · 截止 2027-01-10
  阅读 ███████░░░░░░░░░░░░░  35%  2/6 项完成 · 已用 5h / 计划 8.5h
  编程 ██░░░░░░░░░░░░░░░░░░   9%  1/6 项完成 · 已用 2h / 计划 26.5h
  动手 █████████░░░░░░░░░░░  45%  2/4 项完成 · 已用 1.2h / 计划 5.5h
整条路线 C0 → C5
  ░░░░░░░░░░░░░░░░░░░░   0%  0/6 个战役完成
当前阅读 无。C1-R01、R02 已读完（2026-12-08）；按约终面前的安排，下一篇是 C1-R05 第 1–3 节，R03、R04 约完终面后再读
当前编程任务 C1-P02 校验与计时框架（依赖 C1-H02；任务卡下次开始时起草）
当前动手任务 C1-H03 测量与剖析（等 v1–v5 写完再做，任务卡届时起草）
最近学习 2026-12-09
```
<!-- progress:end -->

## 我怎么开始学习
| 我想 | 怎么做 |
|---|---|
| 学理论（主线）+ 做练习（支线，选做） | 读 AIInfraGuide 的当前章节（见[阅读表](start/campaigns/c1-cuda-sgemm/campaign.md)，自己读，不找 AI）；配套练习在 LeetGPU 上做；读完 / 做完对 Muse 说"读完 <R编号>" / "做完 <S编号>" |
| 写代码 | 对 GPT 说"开始写代码" … "结束" |
| 装环境、跑实验 | 对 Muse 说"准备环境" / "做 C1-H01" |
| 看整条路线 | [ROADMAP](start/ROADMAP.md)：C1 CUDA → C2 Triton → C3 FA2 → C4 推理引擎 → C5 分布式 |

## 学习过程
[journey/](journey/README.md)：时间线、编程日志（GPT）、动手与阅读日志（Muse）、我自己的笔记。

## 学习成果
<!-- results:start -->
| # | 做了什么 | 结论 | 目录 |
|---|---|---|---|
| 01 | 读出 RTX 5060 Laptop 的硬件参数，手算理论峰值（C1-P01） | FP32 峰值 9.68–16.62 TFLOPS（官方 Boost 1455–2497 MHz）；显存带宽 384 GB/s，与官方一致 | [hw/rtx5060-laptop.md](results/hw/rtx5060-laptop.md) |
<!-- results:end -->
相关仓库：[cpp-matmul-performance](https://github.com/lingquan11/cpp-matmul-performance)（前置 C0：CPU 矩阵乘法）· [IC-Design-Learning](https://github.com/lingquan11/IC-Design-Learning)（数字 IC 路线） · 工作流：[learning-workflow](https://github.com/lingquan11/learning-workflow)（三个仓库共用的规则、提示词和进度脚本）
