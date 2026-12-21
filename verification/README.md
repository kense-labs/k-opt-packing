# 有限域契约验证

- 实现提交 `51a176bf451978409a42d5971ced4603cfe05e89`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为一维首次适应递减（FFD）装箱规划器，拒绝超出箱容量的物品并保证总负载守恒与每个箱不超载。
- [独立判据及枚举](model.k) 生成 20 个观察值，期望为真的有 17 个，为假的有 3 个。
- 输入边界为箱容量与物品尺寸组合共 24 组状态，验证箱数不低于总重量除以容量的下界。
- 契约文件 SHA-256 为 `90a3b0727f739f0bd140fa2ea1204a8b435a87cdcd49198dd533ca00432cf67b`。

## 结果

```text
states: 39 generated, 20 distinct, 0 left on queue, depth 2
actions (times enabled): Done=19 Evaluate=19
VERDICT: PASS
states: 41 generated, 21 distinct, 0 left on queue, depth 2
actions (times enabled): Done=20 Evaluate=20
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if items[i] <= 0 || items[i] > cap {` 改为 `    if items[i] <= 0 || items[i] >= cap {` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
