# STATE（≤ 30 行；三个小节各自维护）

- 更新：2026-12-08
- 战役：C1 CUDA SGEMM 阶梯优化（2026-12-07 → 2027-01-10）→ [campaign.md](campaigns/c1-cuda-sgemm/campaign.md)

## 阅读（Muse 记录）
- 当前阅读：无。C1-R01、R02 已读完（2026-12-08）；按约终面前的安排，下一篇是 C1-R05 第 1–3 节，R03、R04 约完终面后再读
- 下一步：开始读时对 Muse 说"在读 C1-R05"

## 编程（GPT 维护）
- 当前编程任务：C1-P01 第一个 CUDA 程序（依赖 C1-H01）→ [p01-first-kernel.md](campaigns/c1-cuda-sgemm/p01-first-kernel.md)
- 上次停在哪：尚未开始
- 卡点：—

## 动手（Muse 维护）
- 当前动手任务：C1-H01 收尾（进行中：版本输出与 ncu 已验收，验收第 3 条 Codex 在 WSL 仓库运行命令待验证；之后是 C1-H02）→ [h01-cuda-wsl.md](campaigns/c1-cuda-sgemm/h01-cuda-wsl.md)
- 环境：WSL2 Ubuntu 26.04.1；CUDA 13.5（nvcc V13.5.37）、ncu 2026.4.0（能采到指标）、cmake 4.2.3、g++ 15.2.0；Windows 驱动 621.24（详见 `results/hw/environment.md`）
- 显卡：RTX 5060 Laptop GPU（笔记本版，不是 5060 Ti），显存实测 8 GB（nvidia-smi 8151 MiB；影响 C3、C4 的规模上限）
