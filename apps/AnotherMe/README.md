# Another Me

**English** | [简体中文](README.zh-CN.md)

Mori lives in a small room on your Mac. What you do together changes the room and the letters Mori writes. Drag Mori out of the window and wait for a star to bite.

![Mori, Toast and a room with a working robot and a planetarium](preview.png)

## A first visit

- Click the desk, window or plants to build a robot, set up a cinema or grow flowers. Give a hobby three turns for a surprise. After nine projects a cat named Toast moves in.
- Drag Mori onto the desktop or press **Space**. The floating character can be moved. After 14 seconds a star appears on the line. Click Mori to bring it home and decorate the lights.
- Drop photos in the room or choose **Gift photo**. Click the wall frame to switch or remove pictures. The local album holds six thumbnails of up to 512 pixels per side. Originals stay untouched.
- Open the journal with **J**, use **L** to change language and **Esc** to dismiss a sheet or call Mori home. Close the main window to quit.

## Time and privacy

Mori completes a project every half hour and leaves a letter after six hours. The clock follows your Mac. On reopening, the simulation applies elapsed time to the last hobby, capped at seven days of work per absence. It writes the latest letter and keeps a short journal. No background agent runs after quitting.

**Learn my routine** is off by default. If enabled, a sample once per running minute checks session idle time. When idle for less than two minutes, the app maps the foreground bundle ID to a hobby using [a local list](src/life.rt). Development, media and reading apps accelerate tinkering, cinema and gardening respectively. Other apps add no hobby bonus. Fifteen active samples between 11 pm and 4 am count as a late night. After three consecutive late nights Mori takes a 20-minute trip.

The sandbox stores progress, hobby totals, recent journal events, night counters, preferences and thumbnails in Application Support. No bundle identifiers, screen contents or typed text are saved. No cloud service is used. **Forget my routine** disables sampling and clears night counters while preserving creations and journal entries.

## Build

Follow the [Open Rattle setup](../../README.md#build-from-source-on-apple-silicon) for an Apple Silicon Mac running macOS 15 or later. From this directory run

```sh
./build.sh
open build/local/AnotherMe.app
```

This creates an ad hoc signed sandboxed app and a ZIP for local testing. Apple has not notarized the build. The build script runs `--test` on both binaries. Run `build/AnotherMe --playtest` in a graphical session for a scripted room and overlay replay with separate ephemeral state. Test real Finder drops separately with an image you choose. Render a sample room with `build/AnotherMe --preview-night-zh`.

[Controller](src/main.rt) · [Simulation](src/life.rt) · [Canvas art](src/art.rt) · [Tests](src/checks.rt)

The controller uses RattleKit's `windows::MultiApp` for the room and its interactive overlay, `activity` for time and optional observations, `files::thumbnail_png` for the album and `sandbox::write_atomic` for state. All application code is Open Rattle.
