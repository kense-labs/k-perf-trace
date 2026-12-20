# k-perf-trace

K1185 · 时间线事件导出 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

时间线事件导出器，校验事件起止单调性（end >= start）与非负时间戳，计算跨度总时长与事件数。

## 架构与安装

根门面 [`perf_trace.k`](perf_trace.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import perf_trace;`：

```sh
k add kense-labs/k-perf-trace --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](perf_trace.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：成对事件起止时间戳组合共 36 组时间线事件导出校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
