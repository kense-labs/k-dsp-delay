# 延迟线接口草案

建议导入名为 `dsp_delay`。以下为讨论用伪签名，未承诺 K ABI。

```text
delay_signal(input, options) -> Result
delay_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 信号样本与滤波参数，首个夹具使用「为延迟线构造最小有效信号样本与滤波参数，调用 delay_signal。对照组覆盖单位脉冲、静音和已知频率单音」 |
| 成功 | 返回数值序列或频域结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。非法采样率或窗口长度必须拒绝 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
