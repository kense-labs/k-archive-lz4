# k-archive-lz4

K0287 · 快速块压缩 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 https://github.com/lz4/lz4/blob/dev/doc/lz4_Frame_format.md 读取现代 LZ4 帧。支持关联块、独立块、串联及可跳过帧，检查头部、块和内容校验、距离、末尾字面量、声明大小及输出限额。具名入口拒绝越界路径。仅操作内存，不支持外部字典与旧版帧。

## 使用与验证

在消费项目运行 `k add kense-labs/k-archive-lz4` 和 `k lock`，然后在源码中使用 `import archive_lz4;`。

[实现](archive_lz4.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

七种回溯距离、九种匹配长度与四档输出额度，独立生成循环后缀并核对失败保留。另测 lz4.frame 4.4.5 与系统 lz4 -dc 交叉验证的空文件、双块 128 KiB 载荷、串联、错误校验、路径越界、全部截断及重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
