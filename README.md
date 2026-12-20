# k-integration-notion

K0594 · 文档数据接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Notion 数据库查询分页客户端：校验 32 位十六进制库 ID、page_size 1..100、游标分页及 429 限流退避。

## 架构与安装

根门面 [`integration_notion.k`](integration_notion.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import integration_notion;`：

```sh
k add kense-labs/k-integration-notion --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](integration_notion.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：数据库 ID 格式、页大小 0..101、空页/末页游标及 429 限流状态组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
