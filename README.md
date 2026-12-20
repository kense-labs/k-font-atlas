# k-font-atlas

K1289 · 字形纹理集 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

字形纹理图集行架（Shelf）打包分配器，在当前行放不下时换行推进并拒绝超出图集高度的字形。

## 架构与安装

根门面 [`font_atlas.k`](font_atlas.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import font_atlas;`：

```sh
k add kense-labs/k-font-atlas --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](font_atlas.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：图集尺寸、当前光标、行高与待打包字形宽高共 48 组图集打包验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
