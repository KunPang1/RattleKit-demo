# RattleKit Demo

**English** · [简体中文](README.zh-CN.md)

**Three Mac games, a menu bar app and a desktop companion, built in [Open Rattle](https://github.com/openrattleorg/rattle) with [RattleKit](https://github.com/KunPang1/RattleKit).**

[Download the games](#downloads) · [Explore Droply](#droply) · [Build from source](#build-from-source-on-apple-silicon) · [MIT license](LICENSE)

## Between Windows

Drag the windows to build a path. Press **Space** to jump onto the raft, then squeeze the reservoir to lift it. Each of the six puzzles uses real macOS windows.

[![A traveler jumps between windows as a narrowing reservoir raises the raft to a star](docs/media/between-windows.gif)](games/BetweenWindows)

*The game renderer draws a sample desktop and title bars for this replay. In play, your own desktop shows through the gaps.* [Window events](games/BetweenWindows/src/main.rt#L440-L495) · [Water and gravity](games/BetweenWindows/src/world.rt#L226-L266)

## Downloads

All three games run on Apple Silicon without installing Rattle. Select a ZIP to download or open the release notes to check its SHA-256 digest.

| Game and controls | macOS | Download | Release notes |
| --- | --- | --- | --- |
| [Between Windows](games/BetweenWindows) | 15+ | [ZIP · 1.4 MB](https://github.com/KunPang1/RattleKit-demo/releases/download/betweenwindows-v1.0.0/BetweenWindows-1.0.0-macOS-arm64.zip) | [1.0.0 · SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/betweenwindows-v1.0.0) |
| [Mochi Tide](games/MochiTide) | 15+ | [ZIP · 1.0 MB](https://github.com/KunPang1/RattleKit-demo/releases/download/mochitide-v1.0.0/MochiTide-1.0.0-macOS-arm64.zip) | [1.0.0 · SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/mochitide-v1.0.0) |
| [OrbitPost](games/OrbitPost) | 13+ | [ZIP · 1.8 MB](https://github.com/KunPang1/RattleKit-demo/releases/download/v1.0.0/OrbitPost-1.0.0-macOS-arm64.zip) | [1.0.0 · SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/v1.0.0) |

Unzip the app and move it to Applications. These builds use ad hoc signatures and have not been notarized by Apple. If macOS cannot verify the developer, [review Apple’s guidance](https://support.apple.com/en-us/102445). Only open software you trust.

## Two more ways to play

| [Mochi Tide](games/MochiTide) | [OrbitPost](games/OrbitPost) |
| --- | --- |
| [![Mochi collide and merge in a seaside jar](docs/media/mochi-tide.gif)](games/MochiTide) | [![A ship swings around a planet and collects three stars on the way to the mailbox](docs/media/orbit-post.gif)](games/OrbitPost) |
| Drop matching animals together. Six merges earn a shake. Can you make the lucky cat before the jar fills up? [Read the collision code](games/MochiTide/src/physics.rt). | Aim a delivery through a planet’s gravity. Each of eight routes gives you one mid-flight turn and a different letter. [Read the flight engine](games/OrbitPost/engine/src/main.rt). |

## Droply

**[Build Droply from source](apps/Droply/README.md#build)** · [Tray logic](apps/Droply/src/main.rt) · [Capture and clipboard](apps/Droply/src/library.rt) · [Privacy](apps/Droply/Privacy.txt)

Select a few files in the tray and preview a batch conversion. Capture a region with **⌃⌥S**, paste with **⌘V**, or pin the clipboard with **⌃⌥P**. Text recognition runs locally. Clipboard history starts off.

<p align="center">
  <img src="docs/media/droply.gif" width="320" alt="Selecting two files and previewing 1024-pixel JPEG copies in Droply">
  <img src="apps/Droply/shots.png" width="320" alt="Droply screenshot history with copy, pin, edit and tray actions">
</p>

## Desktop companion · [Another Me](apps/AnotherMe)

A black pixel cat appears directly on your desktop. Click to pet, drag to position and right-click for fishing, the journal and settings. The paw menu stays available when the studio is closed. Routine learning is off by default.

[![Another Me desktop animation](apps/AnotherMe/desktop.gif)](apps/AnotherMe)

## Build from source on Apple Silicon

Use an Apple Silicon Mac with macOS 15 or later, a graphical login session, Apple Command Line Tools and Python 3. Use [Open Rattle's macos-host branch](https://github.com/openrattleorg/rattle/tree/87e28cb248b464167978c136681bb7fb07b39389/rattle/bootstrap/macos) at `87e28cb248b464167978c136681bb7fb07b39389`. Follow the linked instructions to prepare `build/rattle` and `build/libantt_facade.dylib`. Keep the standard library sources and macOS bootstrap scripts in the checkout. Set `OPEN_RATTLE_ROOT` to the built checkout root. The default is `$HOME/.local/share/open-rattle`. The first build caches the standard library.

```sh
git clone --recurse-submodules https://github.com/KunPang1/RattleKit-demo.git
cd RattleKit-demo
```

The examples pin RattleKit as a Git submodule. For an existing clone, run `git submodule update --init --recursive` at the repository root. Set `RATTLEKIT` to the absolute path of a local framework checkout to override the submodule.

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
