# 有限域契约验证

- 实现提交 `0e67e8631e2ce5f76edef5588432d2cb4b05e4a0`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为读取项目自定义的两列 TSV 锁记录，名称和完整 40 位 Git SHA，最多 256 项。非 K 编译器内置格式，不联网。
- [独立判据及枚举](model.k) 生成 86 个观察值，期望为真的有 1 个，为假的有 85 个。
- 输入边界为0 到 42 位摘要与非十六进制变异，失败保留原始锁表。
- 契约文件 SHA-256 为 `788ca39a101e1c91cf99b2f55ccb6c8f2e9da13aefb937f4a5fbad3996bb29fc`。

## 结果

```text
states: 171 generated, 86 distinct, 0 left on queue, depth 2
actions (times enabled): Done=85 Evaluate=85
VERDICT: PASS
states: 173 generated, 87 distinct, 0 left on queue, depth 2
actions (times enabled): Done=86 Evaluate=86
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if !ok || key.len == 0 || key.len > 63 || sha.len != 40 || lookup(tmp, key) >= 0 || tmp.n == 256 { return false; }` 改为 `        if !ok || key.len == 0 || key.len > 63 || sha.len != 39 || lookup(tmp, key) >= 0 || tmp.n == 256 { return false; }` 后，第 39 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
