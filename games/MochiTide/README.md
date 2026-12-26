# Mochi Tide

**English** | [简体中文](README.zh-CN.md)

A seaside merging game built with Open Rattle and RattleKit. The first lucky cat is the goal. After that, keep playing for a high score. Two lucky cats clear each other.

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

Complete the [Apple Silicon setup](../../README.md#build-from-source-on-apple-silicon), then run these commands in this directory.

```sh
./build.sh
open build/local/MochiTide.app
```

The build runs deterministic checks before and after packaging and writes a locally signed, unnotarized app and ZIP under `build/`. Run `build/MochiTide --playtest` for a short scripted round in a native window. Use `--preview`, `--preview-zh` or `--preview-start` to render a frame to `build/preview.png`.

[Physics and scoring](src/physics.rt) · [Controls](src/main.rt) · [Canvas artwork](src/art.rt) · [Tests](src/checks.rt)

The physics simulation runs at 120 steps per simulated second. Circle contacts use area-weighted separation and impulses. The artwork and icon use RattleKit drawing commands. Sound effects use macOS system sounds.
