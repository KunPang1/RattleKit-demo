# RattleKit Demo

[English](README.md) · **简体中文**

**三款 Mac 游戏、一个菜单栏工具和一位桌面伙伴，用 [Open Rattle](https://github.com/openrattleorg/rattle) 和 [RattleKit](https://github.com/KunPang1/RattleKit/blob/main/README.zh-CN.md) 开发。**

[运行示例](#在-apple-芯片-mac-上从源码构建) · [下载](#下载) · [体验 Droply](#droply) · [MIT 许可](LICENSE)

## 窗口之间

把 Mac 窗口拖到一起，按**空格**跳上木筏，再把水箱拉窄，让水面托着木筏升到星星旁。六道谜题，每一关都要移动或调整真实的 macOS 窗口。

[![小旅人跳上木筏，水箱变窄后水位升高，小旅人跳向下一扇窗](docs/media/between-windows.gif)](games/BetweenWindows/README.zh-CN.md)

*演示中的桌面和标题栏由游戏渲染器绘制。实际游玩时，窗与窗之间露出的是你自己的桌面。* [窗口事件](games/BetweenWindows/src/main.rt#L440-L495) · [水位与重力](games/BetweenWindows/src/world.rt#L226-L266)

## 下载

《另一个我》和三款游戏均适用于搭载 Apple 芯片的 Mac，无需安装 Rattle。点击 ZIP 直接下载，发行说明里可以查看 SHA-256 校验值。

| 应用或游戏 | macOS | 下载 | 发行说明 |
| --- | --- | --- | --- |
| [另一个我](apps/AnotherMe/README.zh-CN.md) | 15+ | [ZIP · 0.88 MB](https://github.com/KunPang1/RattleKit-demo/releases/download/anotherme-v1.1.0/AnotherMe-1.1.0-macOS-arm64.zip) | [1.1.0 · SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/anotherme-v1.1.0) |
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

[**下载《另一个我》1.1.0 · Apple 芯片版 ZIP，0.88 MB**](https://github.com/KunPang1/RattleKit-demo/releases/download/anotherme-v1.1.0/AnotherMe-1.1.0-macOS-arm64.zip) · [发行说明与 SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/anotherme-v1.1.0)

墨会在窗口边缘打盹，双击它就能登上小岛。点岛上的星光，带回松果和萤火虫。也可以开启本地计时，让日常编程、阅读和音乐建设岛上的工坊、森林和街灯。

点击菜单栏爪印，打开[宠物图鉴](apps/AnotherMe/README.zh-CN.md#宠物图鉴)，可以切换六种内置形象，也能导入自己的动作包。小岛进度、日记和照片都会保留。

[![墨的小岛冬夜示例](apps/AnotherMe/museum-zh.png)](apps/AnotherMe/README.zh-CN.md)

## 在 Apple 芯片 Mac 上从源码构建

在搭载 Apple 芯片、运行 macOS 15 或更高版本的 Mac 上打开终端。需要 Apple 命令行工具和 Python 3.9 或更高版本。若尚未安装命令行工具，先执行 `xcode-select --install`。

```sh
git clone --depth 1 https://github.com/KunPang1/RattleKit-demo.git
RattleKit-demo/run
```

输入编号或示例名称，回车即可编译、测试并打开应用。直接回车默认运行《窗口之间》。也可以在 Finder 里打开任一示例目录，双击 **Run.command**。

在仓库根目录用 `./run --list` 查看示例，或按名称直接运行。

| 示例 | 直接运行 |
| --- | --- |
| [窗口之间](games/BetweenWindows/README.zh-CN.md) | `./run BetweenWindows` |
| [麻薯潮汐](games/MochiTide/README.zh-CN.md) | `./run MochiTide` |
| [星际邮差](games/OrbitPost/README.zh-CN.md) | `./run OrbitPost` |
| [另一个我](apps/AnotherMe/README.zh-CN.md) | `./run AnotherMe` |
| [Droply](apps/Droply/README.zh-CN.md) | `./run Droply` |

首次运行会自动获取固定版本的 RattleKit。框架会复用本地 Open Rattle，或下载并校验约 47 MiB 的[预编译工具链](https://github.com/KunPang1/RattleKit/releases/tag/toolchain-87e28cb24-1)。依赖就绪后可离线构建。无需安装 Rust 或单独克隆框架。

- 只构建和测试，使用 `./run --build-only MochiTide`。
- 使用本地框架可设置 `RATTLEKIT` 为其绝对路径。用 `OPEN_RATTLE_ROOT` 指定已有工具链。详见[框架快速开始](https://github.com/KunPang1/RattleKit/blob/main/README.zh-CN.md#跑通第一个窗口)。
- 直接运行各示例的 `build.sh` 也会准备依赖。若应用已在运行，先退出再重建以查看修改。

### Droply

按 Control–Option–D 切换托盘显隐。构建脚本会运行托盘测试并为应用做本地签名。

反复构建测试截图功能时，请参阅[开发证书签名说明](apps/Droply/README.zh-CN.md#从源码构建)。

### OrbitPost

构建脚本会验证引擎契约、运行八关回归测试并为应用做本地签名。

按空格发射或暂停，H 显示三星航线，R 重试，Tab 选关。查看[绘图实现](games/OrbitPost/src/art.rt)、[窗口事件](games/OrbitPost/src/main.rt)和[构建说明](games/OrbitPost/README.zh-CN.md)。

## 许可

示例采用 [MIT 许可](LICENSE)。RattleKit 的许可和第三方声明见[框架仓库](https://github.com/KunPang1/RattleKit/blob/main/README.zh-CN.md#范围与致谢)。
