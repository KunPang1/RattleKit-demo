# RattleKit Demo

**English** · [简体中文](README.zh-CN.md)

**Three Mac games, a menu bar app and a desktop companion, built in [Open Rattle](https://github.com/openrattleorg/rattle) with [RattleKit](https://github.com/KunPang1/RattleKit).**

[Run a demo](#build-from-source-on-apple-silicon) · [Downloads](#downloads) · [Explore Droply](#droply) · [MIT license](LICENSE)

## Between Windows

Drag the windows to build a path. Press **Space** to jump onto the raft, then squeeze the reservoir to lift it. Each of the six puzzles uses real macOS windows.

[![A traveler jumps between windows as a narrowing reservoir raises the raft to a star](docs/media/between-windows.gif)](games/BetweenWindows)

*The game renderer draws a sample desktop and title bars for this replay. In play, your own desktop shows through the gaps.* [Window events](games/BetweenWindows/src/main.rt#L440-L495) · [Water and gravity](games/BetweenWindows/src/world.rt#L226-L266)

## Downloads

Another Me and all three games run on Apple Silicon without installing Rattle. Select a ZIP to download or open the release notes to check its SHA-256 digest.

| App or game | macOS | Download | Release notes |
| --- | --- | --- | --- |
| [Another Me](apps/AnotherMe) | 15+ | [ZIP · 0.88 MB](https://github.com/KunPang1/RattleKit-demo/releases/download/anotherme-v1.1.0/AnotherMe-1.1.0-macOS-arm64.zip) | [1.1.0 · SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/anotherme-v1.1.0) |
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

[**Download Another Me 1.1.0 for Apple Silicon (ZIP, 0.88 MB)**](https://github.com/KunPang1/RattleKit-demo/releases/download/anotherme-v1.1.0/AnotherMe-1.1.0-macOS-arm64.zip) · [Release notes and SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/anotherme-v1.1.0)

Double-click Ink to visit a miniature island. Follow the sparkles to collect pine cones and fireflies. Optional local tracking turns coding, reading and music into a workshop, a forest and a lantern-lit pier.

Open the [pet library](apps/AnotherMe#pet-library) from the paw menu to switch between six built-in looks or import a custom sprite pack. Your island, journal and photos stay with you.

[![Ink’s island with sample data](apps/AnotherMe/museum.png)](apps/AnotherMe)

## Build from source on Apple Silicon

Open Terminal on an Apple Silicon Mac running macOS 15 or later. You need Apple Command Line Tools and Python 3.9 or later. Run `xcode-select --install` if you need the tools.

```sh
git clone --depth 1 https://github.com/KunPang1/RattleKit-demo.git
RattleKit-demo/run
```

Enter a number or name to build, test and open the app. Press Return for Between Windows. In Finder, double-click **Run.command** inside any demo folder to launch it directly.

From the repository root, use `./run --list` to see the choices or run a demo by name.

| Demo | Run directly |
| --- | --- |
| [Between Windows](games/BetweenWindows) | `./run BetweenWindows` |
| [Mochi Tide](games/MochiTide) | `./run MochiTide` |
| [OrbitPost](games/OrbitPost) | `./run OrbitPost` |
| [Another Me](apps/AnotherMe) | `./run AnotherMe` |
| [Droply](apps/Droply) | `./run Droply` |

The first run fetches the pinned RattleKit revision. The framework reuses an existing Open Rattle installation or downloads and verifies the [prebuilt toolchain](https://github.com/KunPang1/RattleKit/releases/tag/toolchain-87e28cb24-1) (about 47 MiB). Later builds work offline. You can skip installing Rust and cloning RattleKit separately.

- To build and test without opening a window, use `./run --build-only MochiTide`.
- Set `RATTLEKIT` to the absolute path of a local framework or `OPEN_RATTLE_ROOT` to a built toolchain. See the [framework quick start](https://github.com/KunPang1/RattleKit#run-the-counter).
- Each demo’s `build.sh` prepares the same dependencies. Quit any running copy before rebuilding to see your edits.

### Droply

Press Control–Option–D to toggle the tray. The build runs the tray checks and signs the app locally.

For capture testing across rebuilds, see the [development signing instructions](apps/Droply/README.md#build).

### OrbitPost

The build checks engine contracts, tests all eight routes and signs the app locally.

Press Space to launch or pause, H to set a three-star course, R to retry and Tab to choose a route.

[Drawing code](games/OrbitPost/src/art.rt) · [Window events](games/OrbitPost/src/main.rt) · [Build and test guide](games/OrbitPost/README.md)

## License

The examples use the [MIT license](LICENSE). See the [framework credits](https://github.com/KunPang1/RattleKit#scope-and-credits) for RattleKit licensing and third-party notices.
