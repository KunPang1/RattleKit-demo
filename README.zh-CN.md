# RattleKit Demo

[English](README.md) | **简体中文**

用 [RattleKit](https://github.com/KunPang1/RattleKit) 开发的原生 macOS 示例集。示例通过 Git 子模块引用固定版本的框架。

## 游戏 · [星际邮差 OrbitPost](games/OrbitPost/README.zh-CN.md)

拖动飞船设定发射角度和推力，借助行星引力收集星星，把信送到收件站。八条航线各有一封回信。每次飞行可在途中改向一次。

[![星际邮差第一关，新月港](games/OrbitPost/start.png)](games/OrbitPost/README.zh-CN.md)

## 在 Apple Silicon Mac 上运行

需要 Apple 命令行工具、Python 3 和带标准库与证明工具的 [Rattle MPE 2026-12-23c](https://github.com/punnerud/rattle-mpe/releases/tag/rattle-native-aarch64-macos-2026-12-23c)。确保 `rattle-mac` 在 PATH 中，或将 `RATTLE_MAC` 设为驱动脚本的绝对路径。实测系统为 macOS 27.4。

```sh
git clone --recurse-submodules https://github.com/KunPang1/RattleKit-demo.git
cd RattleKit-demo/games/OrbitPost
./build.sh
open "OrbitPost.app"
```

已有本仓库时，在仓库根目录运行 `git submodule update --init --recursive` 补齐依赖。开发框架时，可以把 `RATTLEKIT` 设为本地框架目录的绝对路径。构建脚本会验证引擎契约、运行八关回归测试并为应用做本地签名。

按空格发射或暂停，H 显示三星航线，R 重试，Tab 选关。查看[绘图实现](games/OrbitPost/src/art.rt)、[窗口事件](games/OrbitPost/src/main.rt)和[构建说明](games/OrbitPost/README.zh-CN.md)。

## 许可

示例采用 [MIT 许可](LICENSE)。RattleKit 的许可和第三方声明见[框架仓库](https://github.com/KunPang1/RattleKit/blob/main/README.zh-CN.md#范围与致谢)。
