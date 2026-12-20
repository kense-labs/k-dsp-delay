# k-dsp-delay

K1572 · 延迟线 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 环形延迟线处理器，按精确样本延迟读出历史信号并以稳定反馈系数(|fb|<1000)写回环形槽位。

## 架构与安装

根门面 [`dsp_delay.k`](dsp_delay.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import dsp_delay;`：

```sh
k add kense-labs/k-dsp-delay --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](dsp_delay.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：延迟步数(-1..8)与反馈系数(0..1000)共 24 组延迟线验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
