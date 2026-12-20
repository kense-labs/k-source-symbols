# k-source-symbols

K0912 · 符号索引 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

工作区符号索引检索器，按前缀与符号类别（0=全部, 1=fn, 2=struct, 3=const）过滤匹配符号并返回命中数与首匹配行号。

## 架构与安装

根门面 [`source_symbols.k`](source_symbols.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import source_symbols;`：

```sh
k add kense-labs/k-source-symbols --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](source_symbols.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：查询前缀 × 符号类别过滤共 24 组符号索引查询。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
