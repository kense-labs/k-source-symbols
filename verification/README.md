# 有限域契约验证

- 实现提交 `1255b6ff2fef6066fdd8d47e594f4d3940301ad7`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为工作区符号索引检索器，按前缀与符号类别（0=全部, 1=fn, 2=struct, 3=const）过滤匹配符号并返回命中数与首匹配行号。
- [独立判据及枚举](model.k) 生成 20 个观察值，期望为真的有 5 个，为假的有 15 个。
- 输入边界为查询前缀 × 符号类别过滤共 24 组符号索引查询。
- 契约文件 SHA-256 为 `eabd331e6fb4b3cc2f982ab4e358072b0256944e6646817de24f1f427a873675`。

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

在临时副本把 `        let kind_ok = want_kind == 0 || idx.kinds[i] == want_kind;` 改为 `        let kind_ok = true;` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
