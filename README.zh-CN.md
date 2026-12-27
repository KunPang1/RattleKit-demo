# RattleKit Demo

[English](README.md) | **简体中文**

用 [RattleKit](https://github.com/KunPang1/RattleKit) 开发的原生 macOS 示例集。示例通过 Git 子模块引用固定版本的框架。

## 桌面伙伴 · [另一个我 Another Me](apps/AnotherMe/README.zh-CN.md)

和芽芽一起布置房间，把它拖到桌面上钓星星。关掉应用再回来，可能会多一封信或一只小猫。按 **L** 切换语言，作息感知默认关闭。

[![另一个我](apps/AnotherMe/preview-zh.png)](apps/AnotherMe/README.zh-CN.md)

## 工具 · [Droply 文件托盘](apps/Droply/README.zh-CN.md)

Droply 2.0 把文件托盘、剪贴板历史、截图和桌面贴图放进同一个菜单栏面板。可在本机识别文字、取色、标注截图、转换图片、批量改名或创建 ZIP。剪贴板历史默认关闭。

[托盘和导出逻辑](apps/Droply/src/main.rt) · [绘图和设置](apps/Droply/src/art.rt) · [构建说明](apps/Droply/README.zh-CN.md)

<img src="apps/Droply/preview-zh.png" width="350" alt="Droply 文件托盘"> <img src="apps/Droply/settings-zh.png" width="350" alt="Droply 深色设置页">

## 游戏 · [窗口之间 Between Windows](games/BetweenWindows/README.zh-CN.md)

把 Mac 桌面变成六道机关。拖动真实窗口搭桥，缩窄水箱抬起木筏，让一扇窗的雨浇进另一扇窗。

[**下载《窗口之间》Mac 版 1.0.0（ZIP，1.4 MB）**](https://github.com/KunPang1/RattleKit-demo/releases/download/betweenwindows-v1.0.0/BetweenWindows-1.0.0-macOS-arm64.zip) · [发行说明与 SHA-256 校验值](https://github.com/KunPang1/RattleKit-demo/releases/tag/betweenwindows-v1.0.0)

适用于搭载 Apple 芯片、运行 macOS 15 或更高版本的 Mac。解压后将 `BetweenWindows.app` 移到「应用程序」并打开即可，无需安装编译器或 Rattle。按 **L** 可切换简体中文和英文。

此版本使用临时签名，尚未经过 Apple 公证。如果 macOS 提示无法验证开发者，请参阅 [Apple 的说明](https://support.apple.com/zh-cn/102445)，仅在信任来源时继续。

[![窗口之间](games/BetweenWindows/preview-zh.png)](games/BetweenWindows/README.zh-CN.md)

## 游戏 · [麻薯潮汐 Mochi Tide](games/MochiTide/README.zh-CN.md)

把小动物麻薯投进海边的玻璃罐。同类相碰就会合成，连续合成可以叠加分数。合成六次后摇一摇，试试能不能在溢出前合出招财猫。

[**下载《麻薯潮汐》Mac 版 1.0.0（ZIP，1.0 MB）**](https://github.com/KunPang1/RattleKit-demo/releases/download/mochitide-v1.0.0/MochiTide-1.0.0-macOS-arm64.zip) · [发行说明与 SHA-256 校验值](https://github.com/KunPang1/RattleKit-demo/releases/tag/mochitide-v1.0.0)

适用于搭载 Apple 芯片、运行 macOS 15 或更高版本的 Mac。解压后将 `MochiTide.app` 移到「应用程序」并打开即可，无需安装编译器或 Rattle。按 **L** 可切换简体中文和英文。

此版本使用临时签名，尚未经过 Apple 公证。如果 macOS 提示无法验证开发者，请参阅 [Apple 的说明](https://support.apple.com/zh-cn/102445)，仅在信任来源时继续。

[![麻薯潮汐](games/MochiTide/preview-zh.png)](games/MochiTide/README.zh-CN.md)

## 游戏 · [星际邮差 OrbitPost](games/OrbitPost/README.zh-CN.md)

拖动飞船设定发射角度和推力，借助行星引力收集星星，把信送到收件站。八条航线各有一封回信。每次飞行可在途中改向一次。

[**下载《星际邮差》Mac 版 1.0.0（ZIP，1.8 MB）**](https://github.com/KunPang1/RattleKit-demo/releases/download/v1.0.0/OrbitPost-1.0.0-macOS-arm64.zip) · [发行说明与 SHA-256 校验值](https://github.com/KunPang1/RattleKit-demo/releases/tag/v1.0.0)

适用于搭载 Apple 芯片、运行 macOS 13 或更高版本的 Mac。解压后将 `OrbitPost.app` 移到「应用程序」并打开即可，无需安装编译器或 Rattle。游戏界面为英文。

此版本使用临时签名，尚未经过 Apple 公证。如果 macOS 提示无法验证开发者，请参阅 [Apple 的说明](https://support.apple.com/zh-cn/102445)，仅在信任来源时继续。

[![星际邮差第一关，新月港](games/OrbitPost/start.png)](games/OrbitPost/README.zh-CN.md)

## 在 Apple 芯片 Mac 上从源码构建

在 Apple 芯片 Mac 上使用 macOS 15 或更高版本、图形登录会话、Apple 命令行工具和 Python 3。使用 [Open Rattle 的 macos-host 分支](https://github.com/openrattleorg/rattle/tree/87e28cb248b464167978c136681bb7fb07b39389/rattle/bootstrap/macos)，本项目适配的提交为 `87e28cb248b464167978c136681bb7fb07b39389`。请按该版本的说明准备 `build/rattle` 和 `build/libantt_facade.dylib`，保留仓库中的标准库及 macOS 脚本。 将 `OPEN_RATTLE_ROOT` 指向已构建的仓库根目录，默认路径为 `$HOME/.local/share/open-rattle`。首次构建会缓存标准库。

```sh
git clone --recurse-submodules https://github.com/KunPang1/RattleKit-demo.git
cd RattleKit-demo
```

已有本仓库时，在仓库根目录运行 `git submodule update --init --recursive` 补齐依赖。也可以将 `RATTLEKIT` 设为本地框架目录的绝对路径。

### Another Me

```sh
apps/AnotherMe/build.sh
open apps/AnotherMe/build/local/AnotherMe.app
```

### Droply

```sh
apps/Droply/build.sh
open apps/Droply/build/local/Droply.app
```

按 Control–Option–D 切换托盘显隐。构建脚本会运行托盘测试并为应用做本地签名。

反复构建测试截图功能时，请参阅[开发证书签名说明](apps/Droply/README.zh-CN.md#从源码构建)。

### Between Windows

```sh
games/BetweenWindows/build.sh
open games/BetweenWindows/build/local/BetweenWindows.app
```

### Mochi Tide

```sh
games/MochiTide/build.sh
open games/MochiTide/build/local/MochiTide.app
```

### OrbitPost

```sh
games/OrbitPost/build.sh
open games/OrbitPost/OrbitPost.app
```

构建脚本会验证引擎契约、运行八关回归测试并为应用做本地签名。

按空格发射或暂停，H 显示三星航线，R 重试，Tab 选关。查看[绘图实现](games/OrbitPost/src/art.rt)、[窗口事件](games/OrbitPost/src/main.rt)和[构建说明](games/OrbitPost/README.zh-CN.md)。

## 许可

示例采用 [MIT 许可](LICENSE)。RattleKit 的许可和第三方声明见[框架仓库](https://github.com/KunPang1/RattleKit/blob/main/README.zh-CN.md#范围与致谢)。
