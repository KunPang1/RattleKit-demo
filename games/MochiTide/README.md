# Mochi Tide

**English** | [简体中文](README.zh-CN.md)

A seaside merging game built with Open Rattle and RattleKit. The first lucky cat is the goal. After that, keep playing for a high score. Two lucky cats clear each other.

[**Download Mochi Tide 1.0.0 for Mac (ZIP, 1.0 MB)**](https://github.com/KunPang1/RattleKit-demo/releases/download/mochitide-v1.0.0/MochiTide-1.0.0-macOS-arm64.zip) · [Release notes and SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/mochitide-v1.0.0)

Requires an Apple Silicon Mac running macOS 15 or later. Unzip the download, move `MochiTide.app` to Applications and open it. No compiler or Rattle installation is required. Press **L** to switch between English and Simplified Chinese.

This build uses an ad hoc signature and has not been notarized by Apple. If macOS cannot verify the developer, see [Apple’s instructions](https://support.apple.com/en-us/102445). Only proceed if you trust the source.

![Mochi Tide during a round](preview.png)

## Play

Try pressing Space at the starting position. Two pink cats make a chick, and a second chick is waiting nearby. Follow the arrows on the guide to discover all nine animals.

| Control | Action |
| --- | --- |
| Point and click, or drag and release inside the jar | Aim and drop |
| ← / → | Move the aim. Hold Shift for smaller steps. |
| Space or Return | Drop or accept the main action in a dialog |
| X | Swap the current and next mochi |
| S | Shake the jar after six merges |
| P or Esc | Pause or resume. Press R while paused to start over. |
| H / M / L | Help, sound, language |

Merge again within 1.15 seconds to build a multiplier up to ×9. The dashed line marks the danger zone. If the pile stays above it for 2.5 seconds, the round ends. A charged shake resets the countdown and can free trapped pairs. A new drop only counts toward overflow after it touches the pile.

The best score, language and sound preference are stored locally. The round ends when you close the window.

## Build and check

Double-click **Run.command** in this directory or run the following command from the repository root. The [first run](../../README.md#build-from-source-on-apple-silicon) prepares the framework and toolchain automatically.

```sh
./run MochiTide
```

The build runs deterministic checks before and after packaging and writes a locally signed, unnotarized app and ZIP under `build/`. Run `build/MochiTide --playtest` for a short scripted round in a native window. Use `--preview`, `--preview-zh` or `--preview-start` to render a frame to `build/preview.png`.

[Physics and scoring](src/physics.rt) · [Controls](src/main.rt) · [Canvas artwork](src/art.rt) · [Tests](src/checks.rt)

The physics simulation runs at 120 steps per simulated second. Circle contacts use area-weighted separation and impulses. The artwork and icon use RattleKit drawing commands. Sound effects use macOS system sounds.
