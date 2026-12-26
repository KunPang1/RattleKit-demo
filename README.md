# RattleKit Demo

**English** | [简体中文](README.zh-CN.md)

Native macOS examples built with [RattleKit](https://github.com/KunPang1/RattleKit). A Git submodule pins the framework version used by the examples.

## Game · [OrbitPost](games/OrbitPost)

Deliver mail across eight star systems. Drag from your ship to set the launch angle and power, then let gravity bend your path toward the mailbox. You get one mid-flight turn per delivery. Collect all three stars and read a different reply at the end of each route.

[![Moon Harbor, the first route in OrbitPost](games/OrbitPost/start.png)](games/OrbitPost)

## Run on Apple Silicon

Install Apple Command Line Tools, Python 3 and [Rattle MPE 2026-12-23c](https://github.com/punnerud/rattle-mpe/releases/tag/rattle-native-aarch64-macos-2026-12-23c) with its standard library and proof tools. Put `rattle-mac` on your `PATH` or set `RATTLE_MAC` to its absolute path. We tested on macOS 27.4.

```sh
git clone --recurse-submodules https://github.com/KunPang1/RattleKit-demo.git
cd RattleKit-demo/games/OrbitPost
./build.sh
open OrbitPost.app
```

For an existing clone, run `git submodule update --init --recursive` at the repository root. To test a local framework checkout, set `RATTLEKIT` to its absolute path. The build checks the engine contracts, runs regression tests for all eight routes and signs the app locally.

Press Space to launch or pause, H to set a three-star course, R to retry and Tab to choose a route.

[Drawing code](games/OrbitPost/src/art.rt) · [Window events](games/OrbitPost/src/main.rt) · [Build and test guide](games/OrbitPost/README.md)

## License

The examples use the [MIT license](LICENSE). See the [framework credits](https://github.com/KunPang1/RattleKit#scope-and-credits) for RattleKit licensing and third-party notices.
