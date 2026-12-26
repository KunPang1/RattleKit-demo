# 麻薯潮汐 Mochi Tide

[English](README.md) | **简体中文**

用 Open Rattle 和 RattleKit 做的海边合成小游戏。第一局的目标是合出招财猫。达成后可以继续冲高分，两只招财猫相遇会一起消除。

[**下载《麻薯潮汐》Mac 版 1.0.0（ZIP，1.0 MB）**](https://github.com/KunPang1/RattleKit-demo/releases/download/mochitide-v1.0.0/MochiTide-1.0.0-macOS-arm64.zip) · [发行说明与 SHA-256 校验值](https://github.com/KunPang1/RattleKit-demo/releases/tag/mochitide-v1.0.0)

适用于搭载 Apple 芯片、运行 macOS 15 或更高版本的 Mac。解压后将 `MochiTide.app` 移到「应用程序」并打开即可，无需安装编译器或 Rattle。按 **L** 可切换简体中文和英文。

此版本使用临时签名，尚未经过 Apple 公证。如果 macOS 提示无法验证开发者，请参阅 [Apple 的说明](https://support.apple.com/zh-cn/102445)，仅在信任来源时继续。

![游戏中的麻薯潮汐](preview-zh.png)

## 玩法

开局先在正中按一次空格。两只粉猫会合成小鸡，旁边正好还有一只小鸡在等它。沿着右侧图鉴的箭头，可以依次合出九种小动物。

| 操作 | 效果 |
| --- | --- |
| 移动鼠标后点击，或在罐内拖动后松手 | 瞄准并投放 |
| ← / → | 移动落点，按住 Shift 微调 |
| 空格或回车 | 投放，或确认弹窗中的主要操作 |
| X | 交换当前和下一只麻薯 |
| S | 合成六次后摇动罐子 |
| P 或 Esc | 暂停或继续，暂停时按 R 重新开局 |
| H / M / L | 查看帮助、切换音效、切换语言 |

在 1.15 秒内接着合成就能叠加连击，最高九倍。麻薯堆超过虚线持续 2.5 秒就会溢出。攒满能量后，摇一摇可以重置倒计时，也有机会让被隔开的对子撞到一起。刚投下的麻薯在接触其他麻薯前不会触发溢出。

最高分、语言和音效偏好保存在本机。关闭窗口会结束当前对局。

## 构建与测试

按[主仓库说明](../../README.zh-CN.md#在-apple-芯片-mac-上从源码构建)配置 Apple 芯片 Mac 开发环境后，在本目录运行以下命令。

```sh
./build.sh
open build/local/MochiTide.app
```

脚本在打包前后执行自动测试，生成本地签名的应用和 ZIP，未做 Apple 公证。运行 `build/MochiTide --playtest` 可以在原生窗口中回放一段操作。使用 `--preview`、`--preview-zh` 或 `--preview-start` 可将对应画面输出到 `build/preview.png`。

[物理与计分](src/physics.rt) · [窗口与操作](src/main.rt) · [画面绘制](src/art.rt) · [测试](src/checks.rt)

每秒模拟 120 个物理步，按圆的面积分配碰撞冲量和位置修正。场景、角色和图标都用 RattleKit 绘制，音效来自 macOS 系统。
