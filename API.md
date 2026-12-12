# 符号索引接口草案

建议导入名为 `source_symbols`。以下为讨论用伪签名，未承诺 K ABI。

```text
find_symbol(input, options) -> Result
symbols_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 源码与位置范围，首个夹具使用「为符号索引构造最小有效源码与位置范围，调用 find_symbol。对照组覆盖中英文标识和局部修改」 |
| 成功 | 返回语法结果或编辑集合，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。语法错误后保留可用的前缀范围 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
