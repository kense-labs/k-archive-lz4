# 有限域契约验证

- 实现提交 `cc43ae1d2f657753a9d4f591aed4e4ed6b277934`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按 https://github.com/lz4/lz4/blob/dev/doc/lz4_Frame_format.md 读取现代 LZ4 帧。支持关联块、独立块、串联及可跳过帧，检查头部、块和内容校验、距离、末尾字面量、声明大小及输出限额。具名入口拒绝越界路径。仅操作内存，不支持外部字典与旧版帧。
- [独立判据及枚举](model.k) 生成 252 个观察值，期望为真的有 40 个，为假的有 212 个。
- 输入边界为七种回溯距离、九种匹配长度与四档输出额度，独立生成循环后缀并核对失败保留。另测 lz4.frame 4.4.5 与系统 lz4 -dc 交叉验证的空文件、双块 128 KiB 载荷、串联、错误校验、路径越界、全部截断及重放。
- 契约文件 SHA-256 为 `ea0f74f672b3e563f460cdfbea7301fcc4a9a6c93732255a95eb368e63209d95`。

## 结果

```text
states: 503 generated, 252 distinct, 0 left on queue, depth 2
actions (times enabled): Done=251 Evaluate=251
VERDICT: PASS
states: 505 generated, 253 distinct, 0 left on queue, depth 2
actions (times enabled): Done=252 Evaluate=252
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `out.len - match_start < 12` 改为 `out.len - match_start <= 12` 后，第 48 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
