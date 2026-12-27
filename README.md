# RattleKit Demo

**English** | [简体中文](README.zh-CN.md)

Native macOS examples built with [RattleKit](https://github.com/KunPang1/RattleKit). A Git submodule pins the framework version used by the examples.

## Desktop companion · [Another Me](apps/AnotherMe)

Build a little home with Mori and drag the character onto your desktop to fish for stars. Come back later to find a letter or a new cat. **L** switches languages. Routine learning is off by default.

[![Another Me](apps/AnotherMe/preview.png)](apps/AnotherMe)

## Utility · [Droply](apps/Droply)

Droply 2.0 combines a file tray, optional clipboard history, screenshots and floating pins. Annotate captures, recognize text locally, sample colors and export files in batches. Clipboard history starts off.

[Tray and export logic](apps/Droply/src/main.rt) · [Drawing and settings](apps/Droply/src/art.rt) · [Build guide](apps/Droply/README.md)

<img src="apps/Droply/preview.png" width="350" alt="Droply file tray"> <img src="apps/Droply/settings.png" width="350" alt="Droply settings in dark mode">

## Game · [Between Windows](games/BetweenWindows)

Solve six puzzles on your Mac desktop. Line up real windows to jump across gaps, narrow a reservoir to lift a raft and send rain from one window into another.

[**Download Between Windows 1.0.0 for Mac (ZIP, 1.4 MB)**](https://github.com/KunPang1/RattleKit-demo/releases/download/betweenwindows-v1.0.0/BetweenWindows-1.0.0-macOS-arm64.zip) · [Release notes and SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/betweenwindows-v1.0.0)

Requires an Apple Silicon Mac running macOS 15 or later. Unzip the download, move `BetweenWindows.app` to Applications and open it. No compiler or Rattle installation is required. Press **L** to switch between English and Simplified Chinese.

This build uses an ad hoc signature and has not been notarized by Apple. If macOS cannot verify the developer, see [Apple’s instructions](https://support.apple.com/en-us/102445). Only proceed if you trust the source.

[![Between Windows](games/BetweenWindows/preview.png)](games/BetweenWindows)

## Game · [Mochi Tide](games/MochiTide)

Drop animal mochi into a seaside jar. Match pairs, chain merges and spend six merges on a shake to rescue a crowded board. Can you make the lucky cat?

[**Download Mochi Tide 1.0.0 for Mac (ZIP, 1.0 MB)**](https://github.com/KunPang1/RattleKit-demo/releases/download/mochitide-v1.0.0/MochiTide-1.0.0-macOS-arm64.zip) · [Release notes and SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/mochitide-v1.0.0)

Requires an Apple Silicon Mac running macOS 15 or later. Unzip the download, move `MochiTide.app` to Applications and open it. No compiler or Rattle installation is required. Press **L** to switch between English and Simplified Chinese.

This build uses an ad hoc signature and has not been notarized by Apple. If macOS cannot verify the developer, see [Apple’s instructions](https://support.apple.com/en-us/102445). Only proceed if you trust the source.

[![Mochi Tide](games/MochiTide/preview.png)](games/MochiTide)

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

Press Control–Option–D to toggle the tray. The build runs the tray checks and signs the app locally.

For capture testing across rebuilds, see the [development signing instructions](apps/Droply/README.md#build).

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

The build checks engine contracts, tests all eight routes and signs the app locally.

Press Space to launch or pause, H to set a three-star course, R to retry and Tab to choose a route.

[Drawing code](games/OrbitPost/src/art.rt) · [Window events](games/OrbitPost/src/main.rt) · [Build and test guide](games/OrbitPost/README.md)

## License

The examples use the [MIT license](LICENSE). See the [framework credits](https://github.com/KunPang1/RattleKit#scope-and-credits) for RattleKit licensing and third-party notices.
