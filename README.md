# RattleKit Demo

**English** | [简体中文](README.zh-CN.md)

Native macOS examples built with [RattleKit](https://github.com/KunPang1/RattleKit). A Git submodule pins the framework version used by the examples.

## Utility · [DropDock](apps/DropDock)

Collect files from different folders in a floating tray. Press Space for Quick Look, drag the stack into another app or export numbered copies, converted images and ZIP archives. DropDock supports English and Simplified Chinese, light and dark appearances, and menu bar shortcuts.

[Tray and export logic](apps/DropDock/src/main.rt) · [Drawing and settings](apps/DropDock/src/art.rt) · [Build guide](apps/DropDock/README.md)

<img src="apps/DropDock/preview.png" width="350" alt="DropDock file tray"> <img src="apps/DropDock/settings.png" width="350" alt="DropDock settings in dark mode">

## Game · [OrbitPost](games/OrbitPost)

Deliver mail across eight star systems. Drag from your ship to set the launch angle and power, then let gravity bend your path toward the mailbox. You get one mid-flight turn per delivery. Collect all three stars and read a different reply at the end of each route.

[**Download OrbitPost 1.0.0 for Mac (ZIP, 1.8 MB)**](https://github.com/KunPang1/RattleKit-demo/releases/download/v1.0.0/OrbitPost-1.0.0-macOS-arm64.zip) · [Release notes and SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/v1.0.0)

Requires an Apple Silicon Mac running macOS 13 or later. Unzip the file, move `OrbitPost.app` to Applications and open it. No compiler or Rattle installation is required.

This build uses an ad hoc signature and has not been notarized by Apple. If macOS cannot verify the developer, see [Apple’s instructions](https://support.apple.com/en-us/102445). Only proceed if you trust the source.

[![Moon Harbor, the first route in OrbitPost](games/OrbitPost/start.png)](games/OrbitPost)

## Build from source on Apple Silicon

Use an Apple Silicon Mac with macOS 15 or later, a graphical login session, Apple Command Line Tools and Python 3. Use [Open Rattle's macos-host branch](https://github.com/openrattleorg/rattle/tree/87e28cb248b464167978c136681bb7fb07b39389/rattle/bootstrap/macos) at `87e28cb248b464167978c136681bb7fb07b39389`. Follow the linked instructions to prepare `build/rattle` and `build/libantt_facade.dylib`. Keep the standard library sources and macOS bootstrap scripts in the checkout. Set `OPEN_RATTLE_ROOT` to the built checkout root. The default is `$HOME/.local/share/open-rattle`. The first build caches the standard library.

```sh
git clone --recurse-submodules https://github.com/KunPang1/RattleKit-demo.git
cd RattleKit-demo
```

For an existing clone, run `git submodule update --init --recursive` at the repository root. Set `RATTLEKIT` to the absolute path of a local framework checkout to override the submodule.

### DropDock

```sh
apps/DropDock/build.sh
open apps/DropDock/build/local/DropDock.app
```

Press Control–Option–D to toggle the tray. The build runs the tray checks and signs the app locally.

### OrbitPost

```sh
games/OrbitPost/build.sh
open games/OrbitPost/OrbitPost.app
```

The build checks engine contracts, tests all eight routes and signs the app locally.

Press Space to launch or pause, H to set a three-star course, R to retry and Tab to choose a route.

[Drawing code](games/OrbitPost/src/art.rt) · [Window events](games/OrbitPost/src/main.rt) · [Build and test guide](games/OrbitPost/README.md)

## License

The examples use the [MIT license](LICENSE). See the [framework credits](https://github.com/KunPang1/RattleKit#scope-and-credits) for RattleKit licensing and third-party notices.
