# env-check：第一个 CUDA 程序（C1-P01）

`device-info.cu`、`vector-add.cu` 由零醛编写（`[me]`）。下面是 Claude 2026-12-09 在 WSL 里重新编译、运行的原样输出（CUDA 13.5，RTX 5060 Laptop GPU）。

```
$ nvcc -arch=sm_120 -o device-info device-info.cu && nvcc -arch=sm_120 -o vector-add vector-add.cu
$ ./vector-add
n = 16777216: PASS
n = 1000003: PASS
```

两个规模都和 CPU 结果逐元素比较；1000003 不是 block 大小 256 的倍数。`device-info` 的输出按任务卡第 4 步贴进 `results/hw/`。

## 错误注入

零醛和 Muse 当时那次注入的终端输出不在仓库里。下面两次是 Claude 在临时副本上做的，仓库里的代码没有改。

- 下标写错，`B[i]` 改成 `B[i + 1]`：

```
n = 16777216: FAIL at index 0 (got 0.250000, expected 0.000000)
n = 1000003: FAIL at index 0 (got 0.250000, expected 0.000000)
```

- 删掉边界检查 `if (i < n)`：两个规模仍然输出 PASS，越界写没有被逐元素比较发现。
