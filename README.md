# k-opt-packing

K1671 · 装箱规划 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

一维首次适应递减（FFD）装箱规划器，拒绝超出箱容量的物品并保证总负载守恒与每个箱不超载。

## 架构与安装

根门面 [`opt_packing.k`](opt_packing.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import opt_packing;`：

```sh
k add kense-labs/k-opt-packing --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](opt_packing.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：箱容量与物品尺寸组合共 24 组状态，验证箱数不低于总重量除以容量的下界。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
