# k-verify-invariant

K0864 · 不变量监视 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

运行态不变量监视器，逐观测步检查值域区间 [lo, hi] 与单调性，首次违背立即锁存违背步号并维持失败态。

## 架构与安装

根门面 [`verify_invariant.k`](verify_invariant.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import verify_invariant;`：

```sh
k add kense-labs/k-verify-invariant --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](verify_invariant.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：初始锁存态、观测值与区间约束共 36 组监视转换。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
