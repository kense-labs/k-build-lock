# k-build-lock

K 语言的依赖锁文件库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

读取项目自定义的两列 TSV 锁记录，名称和完整 40 位 Git SHA，最多 256 项。非 K 编译器内置格式，不联网。

## 使用

```k
import build_lock from "kense-labs/k-build-lock@main";
```

[实际接口](build_lock.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0 到 42 位摘要与非十六进制变异，失败保留原始锁表。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
