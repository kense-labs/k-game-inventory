# k-game-inventory

K1534 · 物品容器模型 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 背包物品容器模型，校验负重上限与最大槽位堆叠容量，超限时原子拒绝且不改动已有库存。

## 架构与安装

根门面 [`game_inventory.k`](game_inventory.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import game_inventory;`：

```sh
k add kense-labs/k-game-inventory --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](game_inventory.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：新增数量(0..10)、单格堆叠上限与负重上限共 24 组物品容器验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
