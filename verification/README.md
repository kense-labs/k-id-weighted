# 有限域契约验证

- 实现提交 `06071288992b238bc84662775e9a227b30ca54c7`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为离散加权前缀和抽样器，拒绝负权重、全零权重与越界抽取点 roll，保证零权重项永远不会被选中。
- [独立判据及枚举](model.k) 生成 13 个观察值，期望为真的有 6 个，为假的有 7 个。
- 输入边界为权重表 [2, 0, 3, 1](总重 6) 与含负/全零权重下枚举 roll=-1..7，核对落桶区间与零权重零命中不变式。
- 契约文件 SHA-256 为 `c3395bbe4dff62a63c216276149c297ff7f14c565d39a56bddf5986c4ce5934a`。

## 结果

```text
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
states: 27 generated, 14 distinct, 0 left on queue, depth 2
actions (times enabled): Done=13 Evaluate=13
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if roll < 0 || roll >= total` 改为 `if roll < 0 || roll > total` 后，第 8 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
