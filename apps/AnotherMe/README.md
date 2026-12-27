# Another Me

**English** | [简体中文](README.zh-CN.md)

Ink, a small black pixel cat, appears at the bottom of your Mac desktop on launch. The cat walks, watches, flicks its tail and naps. It runs without opening the studio or occupying a Dock slot.

![Ink in motion against a sample skyline](desktop.gif)

## Desktop controls

- Click to pet Ink. Drag to put the cat in one place. Right-click Ink or click the paw in the menu bar to enable **Wander** again. **Call to screen edge** brings Ink back into view.
- Choose **Fish for a star** to collect a star automatically after 14 seconds. Choose **Take a nap** to rest, then click the cat to wake it.
- Drop photos directly on Ink. The album holds six local thumbnails up to 512 pixels per side. Originals stay untouched. Use the menu to open the album, journal or preferences and change languages.
- **Open studio** brings up the optional skyline view. Click the desk, skyline or plants to develop a hobby. Toast joins the studio after nine projects. Press **J** for the journal, **L** for language and **Space** to hide the studio.
- Closing the studio leaves Ink running. Use the paw menu and **Quit Another Me** to exit.

![Optional skyline studio](preview.png)

## Time and privacy

Ink completes a project every half hour and leaves a letter after six hours. The clock follows your Mac. On reopening, the simulation applies elapsed time to the last hobby, capped at seven days of work per absence. It writes the latest letter and keeps a short journal. No background agent runs after quitting.

**Learn my routine** is off by default. If enabled, a sample once per running minute checks session idle time. When idle for less than two minutes, the app maps the foreground bundle ID to a hobby using [a local list](src/life.rt). Development, media and reading apps accelerate tinkering, cinema and gardening respectively. Other apps add no hobby bonus. Fifteen active samples between 11 pm and 4 am count as a late night. After three consecutive late nights Ink takes a 20-minute trip.

The sandbox stores progress, hobby totals, recent journal events, night counters, preferences and thumbnails in Application Support. No bundle identifiers, screen contents or typed text are saved. No cloud service is used. **Forget my routine** disables sampling and clears night counters while preserving creations and journal entries.

## Build

Follow the [Open Rattle setup](../../README.md#build-from-source-on-apple-silicon) for an Apple Silicon Mac running macOS 15 or later. From this directory run

```sh
./build.sh
open build/local/AnotherMe.app
```

This creates an ad hoc signed sandboxed app and a ZIP for local testing. Apple has not notarized the build. The build script runs `--test` on both binaries. Run `build/AnotherMe --playtest` in a graphical session for a scripted desktop and studio replay with separate ephemeral state. Test real Finder drops separately with an image you choose. Render a sample room with `build/AnotherMe --preview-night-zh`.

[Controller](src/main.rt) · [Simulation](src/life.rt) · [Cat animation](src/cat.rt) · [Studio](src/art.rt) · [Tests](src/checks.rt)

The controller uses RattleKit's `windows::MultiApp` for the room and its interactive overlay, `activity` for time and optional observations, `files::thumbnail_png` for the album and `sandbox::write_atomic` for state. All application code is Open Rattle.
