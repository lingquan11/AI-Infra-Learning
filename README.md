[English](#english) | [中文](#中文)

![CUDA](https://img.shields.io/badge/CUDA-111111?style=flat-square) ![License: MIT](https://img.shields.io/badge/License:_MIT-555555?style=flat-square)

---

## English

# AI-Infra-Learning

From CUDA kernels to an LLM inference engine on a single RTX 5060 Laptop GPU: every kernel written from scratch, profiled with Nsight, and reproducible with a single command.

## Learning Progress
<!-- progress:start -->
```
Current Campaign: C1 Step-by-Step CUDA SGEMM Optimization · deadline 2027-01-10
  Reading  ░░░░░░░░░░░░░░░░░░░░   0%  0/6 items done · 0h logged / 8.5h planned
  Coding   ░░░░░░░░░░░░░░░░░░░░   0%  0/6 items done · 0h logged / 26.5h planned
  Hands-on ░░░░░░░░░░░░░░░░░░░░   0%  0/4 items done · 0h logged / 5.5h planned
Full Route: C0 → C5
  ░░░░░░░░░░░░░░░░░░░░   0%  0/6 campaigns done
Current Reading: C1-R01 AIInfraGuide GPU Fundamentals (ready to start)
Current Coding Task: C1-P01 First CUDA program (depends on C1-H01)
Current Hands-on Task: C1-H01 WSL2 + CUDA + ncu (can start early)
Last Studied: 2026-11-25
```
<!-- progress:end -->

## How I Study
| Goal | Workflow |
|---|---|
| Study theory (core track) + exercises (optional) | Read the current AIInfraGuide chapter on my own without AI chat (see the [reading table](start/campaigns/c1-cuda-sgemm/campaign.md)); solve the matching problems on LeetGPU; tell Muse `"读完 <R id>"` (finished reading) or `"做完 <S id>"` (finished exercise) |
| Write `[me]` code | Tell GPT `"开始写代码"` (`"start coding"`) … `"结束"` (`"end"`) |
| Set up tools or run benchmarks | Tell Muse `"准备环境"` (`"prepare the environment"`) or `"做 C1-H01"` (`"do C1-H01"`) |
| View the full roadmap | [ROADMAP](start/ROADMAP.md): C1 CUDA → C2 Triton → C3 FlashAttention-2 → C4 inference engine → C5 distributed training |

## Study Log
[journey/](journey/README.md): milestone timeline, coding log (GPT), hands-on and reading logs (Muse), and my own notes.

## Results
<!-- results:start -->
No benchmark results yet. Campaign C1 (CUDA SGEMM) starts on 2026-12-07; verified numbers will appear here once the first task passes.
<!-- results:end -->

Related repositories: [cpp-matmul-performance](https://github.com/lingquan11/cpp-matmul-performance) (prerequisite C0: CPU matrix multiplication) · [IC-Design-Learning](https://github.com/lingquan11/IC-Design-Learning) (digital IC track) · Workflow: [learning-workflow](https://github.com/lingquan11/learning-workflow) (shared rules, prompts, and progress checker)

---

## 中文

# AI-Infra-Learning

在一张 RTX 5060 Laptop GPU 上，从 CUDA 算子一路做到 LLM 推理引擎：每一步都由我手写实现，用 profiler 验收，可以一键复现。

## 学习进度
<!-- progress:start -->
```
当前战役 C1 CUDA SGEMM 阶梯优化 · 截止 2027-01-10
  阅读 ░░░░░░░░░░░░░░░░░░░░   0%  0/6 项完成 · 已用 0h / 计划 8.5h
  编程 ░░░░░░░░░░░░░░░░░░░░   0%  0/6 项完成 · 已用 0h / 计划 26.5h
  动手 ░░░░░░░░░░░░░░░░░░░░   0%  0/4 项完成 · 已用 0h / 计划 5.5h
整条路线 C0 → C5
  ░░░░░░░░░░░░░░░░░░░░   0%  0/6 个战役完成
当前阅读 C1-R01 AIInfraGuide GPU 基础知识（可以现在就开始读）
当前编程任务 C1-P01 第一个 CUDA 程序（依赖 C1-H01）
当前动手任务 C1-H01 WSL2 + CUDA + ncu（可以提前做）
最近学习 2026-11-25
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
暂无成果：C1 CUDA SGEMM 从 2026-12-07 开始，第一个任务通过后这里换成结论表。
<!-- results:end -->

相关仓库：[cpp-matmul-performance](https://github.com/lingquan11/cpp-matmul-performance)（前置 C0：CPU 矩阵乘法）· [IC-Design-Learning](https://github.com/lingquan11/IC-Design-Learning)（数字 IC 路线） · 工作流：[learning-workflow](https://github.com/lingquan11/learning-workflow)（三个仓库共用的规则、提示词和进度脚本）
