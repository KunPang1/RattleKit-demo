# Between Windows

**English** | [简体中文](README.zh-CN.md)

Carry a little lantern across the gaps on your Mac desktop. Each landscape lives in its own native window. Drag either landscape until the glowing ledges line up. When a dotted arc appears, press **Space** or click the next room.

[**Download Between Windows 1.0.0 for Mac (ZIP, 1.4 MB)**](https://github.com/KunPang1/RattleKit-demo/releases/download/betweenwindows-v1.0.0/BetweenWindows-1.0.0-macOS-arm64.zip) · [Release notes and SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/betweenwindows-v1.0.0)

Requires an Apple Silicon Mac running macOS 15 or later. Unzip the download, move `BetweenWindows.app` to Applications and open it. No compiler or Rattle installation is required. Press **L** to switch between English and Simplified Chinese.

This build uses an ad hoc signature and has not been notarized by Apple. If macOS cannot verify the developer, see [Apple’s instructions](https://support.apple.com/en-us/102445). Only proceed if you trust the source.

![Pip crossing the desktop from a moonlit forest to a reservoir](preview.png)

The illustration uses the game renderer with a sample desktop and title bars. During play your own desktop shows through the gaps.

## Six crossings

| Crossing | What to try |
| --- | --- |
| First light | Bring the blue forest and the sunset gate together. You can jump in either direction. |
| High water | Board the raft. Pull the right grip inward to raise the water. |
| Borrowed rain | Place the cloud window above the dry garden. Leave a narrow gap and wait for the seed to bloom. |
| A turn of gravity | Ride the star wheel. Use **Q** or **E** to turn it, then wait for gravity to settle. |
| The hidden current | Board the ferry and minimize its window with the yellow button or **M**. |
| Last crossing | Combine rain, a rising raft and the ferry. |

Drag a scene or its title bar to move it. **H** toggles a hint, **R** restores the current layout, **L** switches language and **1–6** select unlocked crossings. After lighting the gate, press **Space** again to continue. Close any game window to quit. Progress, language and sound preferences stay on the Mac.

## Build and check

Double-click **Run.command** in this directory or run the following command from the repository root. The [first run](../../README.md#build-from-source-on-apple-silicon) prepares the framework and toolchain automatically.

```sh
./run BetweenWindows
```

The build runs deterministic checks, renders the icon and packages a locally signed sandboxed app and ZIP. The build is for local testing and has no Developer ID notarization.

```sh
build/BetweenWindows --test
build/BetweenWindows --playtest
build/BetweenWindows --preview-zh
```

The second command animates the game's own windows and verifies all six crossings without writing progress. Let the replay finish without moving the windows. Preview mode writes a staged image to `build/preview.png`.

## Implementation

[main.rt](src/main.rt) handles input and drives [RattleKit's multi-window API](../../vendor/RattleKit/src/windows.rt). The controller and three scenes share one clock. A small click-through overlay follows the traveler or falling rain. The game uses content frames in desktop points. It never reads other windows or the desktop image. The ferry animation follows a real minimization event and uses the lower edge of the play area as its waypoint, independent of the system Dock's location.

[world.rt](src/world.rt) contains the geometry, water, pendulum and jump rules. [art.rt](src/art.rt) draws the landscapes and character from canvas primitives. [checks.rt](src/checks.rt) exercises the rules and the native replay.
