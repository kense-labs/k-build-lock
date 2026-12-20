# k-build-lock

K0883 · 依赖锁文件 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

读取项目自定义的两列 TSV 锁记录，名称和完整 40 位 Git SHA，最多 256 项。非 K 编译器内置格式，不联网。

## 架构与安装

公开接口与实现位于 [`build_lock.k`](build_lock.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import build_lock;`：

```sh
k add kense-labs/k-build-lock --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](build_lock.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：0 到 42 位摘要与非十六进制变异，失败保留原始锁表。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
