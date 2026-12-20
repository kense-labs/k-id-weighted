# k-id-weighted

K0199 · 加权抽样 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

离散加权前缀和抽样器，拒绝负权重、全零权重与越界抽取点 roll，保证零权重项永远不会被选中。

## 架构与安装

根门面 [`id_weighted.k`](id_weighted.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import id_weighted;`：

```sh
k add kense-labs/k-id-weighted --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](id_weighted.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：权重表 [2, 0, 3, 1](总重 6) 与含负/全零权重下枚举 roll=-1..7，核对落桶区间与零权重零命中不变式。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
