# 窗口之间

[English](README.md) | **简体中文**

小旅人提着一盏灯，要穿过 Mac 桌面上的缝隙。每一片风景都住在一扇独立的原生窗口里。拖动风景，让两边发光的踏板对齐。出现虚线弧时，按**空格**或点下一扇窗就能跳过去。

[**下载《窗口之间》Mac 版 1.0.0（ZIP，1.4 MB）**](https://github.com/KunPang1/RattleKit-demo/releases/download/betweenwindows-v1.0.0/BetweenWindows-1.0.0-macOS-arm64.zip) · [发行说明与 SHA-256 校验值](https://github.com/KunPang1/RattleKit-demo/releases/tag/betweenwindows-v1.0.0)

适用于搭载 Apple 芯片、运行 macOS 15 或更高版本的 Mac。解压后将 `BetweenWindows.app` 移到「应用程序」并打开即可，无需安装编译器或 Rattle。按 **L** 可切换简体中文和英文。

此版本使用临时签名，尚未经过 Apple 公证。如果 macOS 提示无法验证开发者，请参阅 [Apple 的说明](https://support.apple.com/zh-cn/102445)，仅在信任来源时继续。

![小旅人从月下森林跳向蓄水池](preview-zh.png)

预览图用游戏绘制代码和示意桌面、标题栏合成。游玩时，窗口之间会露出你自己的桌面。

## 六段旅程

| 关卡 | 可以试试 |
| --- | --- |
| 初见微光 | 拉近蓝色森林和夕阳下的灯笼门，向左、向右都能跳。 |
| 水涨船高 | 跳到木筏上，向左拖动水箱右侧的把手，让水面升高。 |
| 借一场雨 | 把雨窗挪到旱园正上方，留一道小缝，等种子开花。 |
| 重力罗盘 | 登上星盘，按 **Q** 或 **E** 旋转，等小旅人落稳。 |
| 暗流 | 登上渡船，点渡船窗口的黄色最小化按钮，或按 **M**。 |
| 最后的渡口 | 把接雨、升起木筏和搭渡船连起来。 |

拖动画面或标题栏都可以移动窗口。**H** 切换提示，**R** 重置本关布局，**L** 切换中英文，**1–6** 选择已解锁关卡。点亮灯笼门后再按**空格**进入下一关。关闭任意游戏窗口即可退出。关卡进度、语言和声音设置保存在本机。

## 构建与测试

按[仓库说明](../../README.zh-CN.md#在-apple-芯片-mac-上从源码构建)配置 Open Rattle。需要搭载 Apple 芯片、运行 macOS 15 或更高版本的 Mac。在本目录执行以下命令。

```sh
./build.sh
open build/local/BetweenWindows.app
```

脚本会执行规则测试、绘制图标，并生成本地签名的沙盒应用和 ZIP。构建产物用于本机测试，未经 Developer ID 公证。

```sh
build/BetweenWindows --test
build/BetweenWindows --playtest
build/BetweenWindows --preview-zh
```

第二条命令会自动操作游戏自己的窗口，验证六关，不写入游戏进度。回放时请让程序自行移动窗口。预览命令把示意图写入 `build/preview.png`。

## 实现

[main.rt](src/main.rt) 通过 [RattleKit 多窗口接口](../../vendor/RattleKit/src/windows.rt) 管理控制窗和三扇场景窗，共享同一个时钟。一个鼠标可穿透的小型透明浮层跟随旅人或雨滴移动。游戏只读取自身窗口内容区的桌面坐标，无需读取其他窗口或桌面画面。渡船由真实最小化事件触发，动画经过游戏区域底边，不依赖系统程序坞的实际位置。

[world.rt](src/world.rt) 负责几何、水位、摆动和跳跃规则。[art.rt](src/art.rt) 用画布图形绘制风景和角色。[checks.rt](src/checks.rt) 提供规则测试和原生窗口回放。
