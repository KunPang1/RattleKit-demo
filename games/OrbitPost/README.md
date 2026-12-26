# OrbitPost

**English** | [简体中文](README.zh-CN.md)

Use gravity to swing past planets, pick up three stars and deliver a letter to the green mailbox.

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

Follow the [repository setup instructions](../../README.md) to initialize the submodule. You need Apple Command Line Tools, Python 3 and `rattle-mac` 2026-12-23c. Set `RATTLE_MAC` to its absolute path if it is outside your `PATH`. Run these commands from this directory.

```sh
./build.sh
build/OrbitKit --test
build/OrbitKit --preview-start
build/OrbitKit --preview
open OrbitPost.app
```

A full build runs `rattle-mac --o3` in `build/core` and checks the engine contracts. The proof log is in `build/core/build/work/prove.log`. [export.py](export.py) checks and exports four LLVM function signatures. Clang produces the object file, and the RattleKit linker script links it with the UI. After the first build, use `./build.sh --ui-only` to reuse the engine object when only the interface changes.

The tests cover eight three-star routes, 7,280 angle and power combinations, 100 scoring inputs, rejection of a second turn, dragging, pausing, retrying and route selection. In a graphical session, `--preview-start` saves the first route to `start.png` and `--preview` saves the guided eighth route to `preview.png`. Tests and previews leave saved progress untouched.

The formal proof covers the Rattle engine's MIR and declared contracts. It excludes symbol export, LLVM lowering, ARM64 machine code, the ABI boundary, the UI and system frameworks.
