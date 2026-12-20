# k-time-calendar

K0054 · 工作日历 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

公历工作日历，基于精确闰年与星期换算，结合周末位掩码与节假日表判断工作日并拒绝非法日期。

## 架构与安装

根门面 [`time_calendar.k`](time_calendar.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import time_calendar;`：

```sh
k add kense-labs/k-time-calendar --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](time_calendar.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖 2024 年 2 月闰日一周与非法日期（2 月 30 日、13 月）及法定节假日，校验周末与假日过滤。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
