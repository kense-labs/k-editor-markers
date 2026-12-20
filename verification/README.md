# 有限域契约验证

- 实现提交 `4df45b83c3ec7f0676e59870e8ac76cffc53fe7b`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为诊断波浪线标记层，校验文档版本与起止范围后挂载错误/警告标记并统计各级别诊断计数。
- [独立判据及枚举](model.k) 生成 72 个观察值，期望为真的有 3 个，为假的有 69 个。
- 输入边界为文档版本、起止偏移与严重级别共 48 组诊断标记验证。
- 契约文件 SHA-256 为 `068d4cc877324018b36d59cc87db8691b9fd2a22c8d01fb54f4fac736e7a9e89`。

## 结果

```text
states: 143 generated, 72 distinct, 0 left on queue, depth 2
actions (times enabled): Done=71 Evaluate=71
VERDICT: PASS
states: 145 generated, 73 distinct, 0 left on queue, depth 2
actions (times enabled): Done=72 Evaluate=72
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if doc_ver != layer.version {` 改为 `    if false {` 后，第 17 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
