# 星际邮差 · RattleKit 版

[English](README.md) | **简体中文**

用行星引力弯折航线，收集三颗星，把信投到收件站。拖动瞄准，空格发射，飞行中可按空格暂停并改向一次。H 引航，R 重试，Tab 选关，方向键微调，Shift 加快。

[**下载《星际邮差》Mac 版 1.0.0（ZIP，1.8 MB）**](https://github.com/KunPang1/RattleKit-demo/releases/download/v1.0.0/OrbitPost-1.0.0-macOS-arm64.zip) · [发行说明与 SHA-256 校验值](https://github.com/KunPang1/RattleKit-demo/releases/tag/v1.0.0)

适用于搭载 Apple 芯片、运行 macOS 13 或更高版本的 Mac。解压后将 `OrbitPost.app` 移到「应用程序」并打开即可，无需安装编译器或 Rattle。游戏界面为英文。

此版本使用临时签名，尚未经过 Apple 公证。如果 macOS 提示无法验证开发者，请参阅 [Apple 的说明](https://support.apple.com/zh-cn/102445)，仅在信任来源时继续。

![第八关的引导航线](preview.png)

## 源码和复现

- [main.rt](src/main.rt) 处理事件、关卡状态、存档和回归检查。
- [art.rt](src/art.rt) 仅调用 RattleKit 的公开绘图 API。星空、行星、飞船、轨迹、英文回信、按钮均为运行时绘制。
- [flight.rt](src/flight.rt) 用固定长度数组调用 [飞行引擎](engine/src/main.rt)。
- [RattleKit](../../vendor/RattleKit) 独立于游戏。可设置 RATTLEKIT 指向库根目录的绝对路径。游戏界面与逻辑均为 Rattle 源码。

在本目录运行以下命令。先按[仓库首页](../../README.zh-CN.md)初始化子模块。完整构建需要 rattle-mac 2026-12-23c、Python 3、Apple 命令行工具。若工具链不在 PATH，请设置 RATTLE_MAC 为 rattle-mac 的绝对路径。

```sh
./build.sh
build/OrbitKit --test
build/OrbitKit --preview-start
build/OrbitKit --preview
open "OrbitPost.app"
```

完整构建会在 build/core 内单独运行 rattle-mac --o3 并检查引擎契约。证明日志为 build/core/build/work/prove.log。[export.py](export.py) 检查并导出四个函数的 LLVM 签名。Clang 生成 .o 后，由 RattleKit 的链接脚本把它与界面链接。仅修改界面时可复用已构建对象并执行 ./build.sh --ui-only。

测试覆盖 8 条三星路线、7280 组方向和推力、100 组计分输入、二次改向拒绝、拖动、暂停、重试与选关。在图形登录会话下，`--preview-start` 将第一关保存为 start.png，`--preview` 将第八关引导航线保存为 preview.png。测试和截图不写存档。

形式化证明覆盖 Rattle 引擎的 MIR 和声明的契约。导出、LLVM 降低、ARM64 机器码、跨语言 ABI、界面及系统框架都在此证明范围之外。
