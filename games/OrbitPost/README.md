# OrbitPost

**English** | [简体中文](README.zh-CN.md)

Use gravity to swing past planets, pick up three stars and deliver a letter to the green mailbox.

[**Download OrbitPost 1.0.0 for Mac (ZIP, 1.8 MB)**](https://github.com/KunPang1/RattleKit-demo/releases/download/v1.0.0/OrbitPost-1.0.0-macOS-arm64.zip) · [Release notes and SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/v1.0.0)

Requires an Apple Silicon Mac running macOS 13 or later. Unzip the file, move `OrbitPost.app` to Applications and open it. No compiler or Rattle installation is required.

This build uses an ad hoc signature and has not been notarized by Apple. If macOS cannot verify the developer, see [Apple’s instructions](https://support.apple.com/en-us/102445). Only proceed if you trust the source.

![A guided three-star flight on Home Orbit, the eighth route](preview.png)

## Controls

| Input | Action |
| --- | --- |
| Drag from the ship | Aim along the dotted path. Drag farther for more power. |
| ← → / ↑ ↓ | Adjust angle or power. Hold Shift for larger steps. |
| Space | Launch. During flight, pause once to change course, then press Space to resume. |
| H / R | Set a three-star course or retry. |
| Tab | Choose a route. |

## Source

- [main.rt](src/main.rt) handles events, route state, saved progress and regression checks.
- [art.rt](src/art.rt) draws the sky, planets, ship, trajectory, letters and controls through the public RattleKit API.
- [flight.rt](src/flight.rt) passes fixed-size arrays to the [flight engine](engine/src/main.rt).
- [RattleKit](../../vendor/RattleKit) is a separate dependency. Set `RATTLEKIT` to the absolute path of a local checkout to override the submodule. The UI and gameplay code are both written in Rattle.

## Build and test

Double-click **Run.command** in this directory or run the following command from the repository root. The [first run](../../README.md#build-from-source-on-apple-silicon) prepares the framework and toolchain automatically.

```sh
./run OrbitPost
```

To build, test and render previews separately, run these commands in this directory.

```sh
./build.sh
build/OrbitKit --test
build/OrbitKit --preview-start
build/OrbitKit --preview
```

The build checks the engine contracts using Open Rattle’s `prove_macos.py`, then compiles the same sources as the `orbit` crate alongside the UI. The standalone proof work directory is `build/proof`.

The tests cover eight three-star routes, 7,280 angle and power combinations, 100 scoring inputs, rejection of a second turn, dragging, pausing, retrying and route selection. In a graphical session, `--preview-start` saves the first route to `start.png` and `--preview` saves the guided eighth route to `preview.png`. Tests and previews leave saved progress untouched.

The proof covers the standalone engine’s MIR and declared contracts. The separate GUI build, integrated gameplay, ARM64 machine code, callback adapter and system frameworks are outside its scope.
