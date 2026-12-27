# RattleKit Demo

[English](README.md) · **简体中文**

**三款 Mac 游戏、一个菜单栏工具和一位桌面伙伴，用 [Open Rattle](https://github.com/openrattleorg/rattle) 和 [RattleKit](https://github.com/KunPang1/RattleKit/blob/main/README.zh-CN.md) 开发。**

[下载游戏](#下载) · [体验 Droply](#droply) · [从源码构建](#在-apple-芯片-mac-上从源码构建) · [MIT 许可](LICENSE)

## 窗口之间

把 Mac 窗口拖到一起，按**空格**跳上木筏，再把水箱拉窄，让水面托着木筏升到星星旁。六道谜题，每一关都要移动或调整真实的 macOS 窗口。

[![小旅人跳上木筏，水箱变窄后水位升高，小旅人跳向下一扇窗](docs/media/between-windows.gif)](games/BetweenWindows/README.zh-CN.md)

*演示中的桌面和标题栏由游戏渲染器绘制。实际游玩时，窗与窗之间露出的是你自己的桌面。* [窗口事件](games/BetweenWindows/src/main.rt#L440-L495) · [水位与重力](games/BetweenWindows/src/world.rt#L226-L266)

## 下载

三款游戏均适用于搭载 Apple 芯片的 Mac，无需安装 Rattle。点击 ZIP 直接下载，发行说明里可以查看 SHA-256 校验值。

| 游戏和操作 | macOS | 下载 | 发行说明 |
| --- | --- | --- | --- |
| [窗口之间](games/BetweenWindows/README.zh-CN.md) | 15+ | [ZIP · 1.4 MB](https://github.com/KunPang1/RattleKit-demo/releases/download/betweenwindows-v1.0.0/BetweenWindows-1.0.0-macOS-arm64.zip) | [1.0.0 · SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/betweenwindows-v1.0.0) |
| [麻薯潮汐](games/MochiTide/README.zh-CN.md) | 15+ | [ZIP · 1.0 MB](https://github.com/KunPang1/RattleKit-demo/releases/download/mochitide-v1.0.0/MochiTide-1.0.0-macOS-arm64.zip) | [1.0.0 · SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/mochitide-v1.0.0) |
| [星际邮差](games/OrbitPost/README.zh-CN.md) | 13+ | [ZIP · 1.8 MB](https://github.com/KunPang1/RattleKit-demo/releases/download/v1.0.0/OrbitPost-1.0.0-macOS-arm64.zip) | [1.0.0 · SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/v1.0.0) |

解压后把应用移到「应用程序」文件夹。这些版本采用临时签名，尚未通过 Apple 公证。若系统提示无法验证开发者，请先查看 [Apple 的说明](https://support.apple.com/zh-cn/102445)，仅在信任来源时打开。

## 再玩两款

| [麻薯潮汐](games/MochiTide/README.zh-CN.md) | [星际邮差](games/OrbitPost/README.zh-CN.md) |
| --- | --- |
| [![小动物麻薯落入玻璃罐，碰撞后连续合成](docs/media/mochi-tide.gif)](games/MochiTide/README.zh-CN.md) | [![飞船借行星引力绕行，收集三颗星后把信送到邮箱](docs/media/orbit-post.gif)](games/OrbitPost/README.zh-CN.md) |
| 把同类小动物投到一起，每合成六次就能摇一次罐子。你能在罐子装满前合出招财猫吗？[碰撞与合成代码](games/MochiTide/src/physics.rt) | 借行星引力送信，途中只有一次改向机会。八条航线各有一封不同的回信。[飞行引擎源码](games/OrbitPost/engine/src/main.rt) |

## Droply

**[从源码构建 Droply](apps/Droply/README.zh-CN.md#从源码构建)** · [托盘逻辑](apps/Droply/src/main.rt) · [截图与剪贴板](apps/Droply/src/library.rt) · [隐私说明](apps/Droply/Privacy.zh-CN.txt)

在托盘里勾选文件，预览批量转换结果。按 **⌃⌥S** 区域截图，**⌘V** 粘贴，或按 **⌃⌥P** 把剪贴板内容贴在桌面上。文字识别在本机完成，剪贴板历史默认关闭。

<p align="center">
  <img src="docs/media/droply.gif" width="320" alt="在 Droply 中选出两张图片，预览长边为 1024 像素的 JPEG 副本">
  <img src="apps/Droply/shots-zh.png" width="320" alt="Droply 截图页，可复制、贴图、标注或加入托盘">
</p>

## 桌面伙伴 · [另一个我 Another Me](apps/AnotherMe/README.zh-CN.md)

启动后黑猫直接出现在桌面。单击摸猫，拖动定位，右键或点菜单栏爪印可钓星、打开日记和设置。关闭工作室后桌宠继续运行。作息感知默认关闭。

[![另一个我桌面动画](apps/AnotherMe/desktop.gif)](apps/AnotherMe/README.zh-CN.md)

## 在 Apple 芯片 Mac 上从源码构建

在 Apple 芯片 Mac 上使用 macOS 15 或更高版本、图形登录会话、Apple 命令行工具和 Python 3。使用 [Open Rattle 的 macos-host 分支](https://github.com/openrattleorg/rattle/tree/87e28cb248b464167978c136681bb7fb07b39389/rattle/bootstrap/macos)，本项目适配的提交为 `87e28cb248b464167978c136681bb7fb07b39389`。请按该版本的说明准备 `build/rattle` 和 `build/libantt_facade.dylib`，保留仓库中的标准库及 macOS 脚本。将 `OPEN_RATTLE_ROOT` 指向已构建的仓库根目录，默认路径为 `$HOME/.local/share/open-rattle`。首次构建会缓存标准库。

```sh
git clone --recurse-submodules https://github.com/KunPang1/RattleKit-demo.git
cd RattleKit-demo
```

示例通过 Git 子模块固定 RattleKit 的版本。已有本仓库时，在仓库根目录运行 `git submodule update --init --recursive` 补齐依赖。也可以将 `RATTLEKIT` 设为本地框架目录的绝对路径。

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
