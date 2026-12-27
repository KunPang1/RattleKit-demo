# Another Me

**English** | [简体中文](README.zh-CN.md)

Ink, a small black pixel cat, appears at the bottom of your Mac desktop on launch. The cat walks, watches, flicks its tail and naps. It runs without opening the studio or occupying a Dock slot.

![Ink on the desktop quay with sample data](quay.png)

## Time Museum

Right-click Ink or use the paw menu and open **Time Museum**. Try **Preview growth · 24s** to grow a sample town. Sample time is never written to your history. You can also start the preview from **City options** without opening a window.

![Time Museum with sample data](museum.png)

**Local tracking starts off** and is independent of **Learn my routine**. When enabled, the app checks the foreground app category, idle time and player output about every 15 seconds. An interval counts only when both samples match. It skips long gaps, restarts and midnight boundaries.

- Work in Xcode, VS Code or Terminal to expand the factory. Coding stops counting after two idle minutes.
- Read in Books, Preview or Obsidian to grow a forest. Reading stops counting after five idle minutes. Browsers are excluded unless you choose to count all supported browser time under **City options**.
- Active output streams from players such as Apple Music, Spotify and QQ Music light lamps even during coding or reading. Silent streams may count. Browser audio and some players may be missed. No sound is recorded and no track metadata is read.

Times are estimates based on [local app lists](src/city.rt). On walks Ink heads toward the active district. Notes drift above the cat during music. Drag Ink to move the town. The scenery lets clicks through. Turning off **Desktop city** hides the scene. Use **Pause local tracking** to stop counting.

Use the arrow keys to revisit recorded days. The museum shows cumulative time through the chosen date and the amount added that day. The desktop stays in the present. Each distant tower represents one of the latest 23 active days, with its roof colored for the leading category. The sandbox file `museum.bin` holds the layout seed, preferences and daily seconds per category. Days beyond the latest 366 active days are folded into totals. No URLs, file names or per-app history are saved. **City options → Erase city** stops tracking and resets the city while keeping Ink, photos and the journal.

## Desktop controls

- Click to pet Ink. Drag to put the cat in one place. Right-click Ink or click the paw in the menu bar to enable **Wander** again. **Call to screen edge** brings Ink back into view.
- Choose **Fish for a star** to collect a star automatically after 14 seconds. Choose **Take a nap** to rest, then click the cat to wake it.
- Drop photos directly on Ink. The album holds six local thumbnails up to 512 pixels per side. Originals stay untouched. Use the menu to open the album, journal or preferences and change languages.
- **Open studio** brings up the optional skyline view. Click the desk, skyline or plants to develop a hobby. Toast joins the studio after nine projects. Press **J** for the journal, **L** for language and **Space** to hide the studio.
- Closing the studio leaves Ink running. Use the paw menu and **Quit Another Me** to exit.

![Ink in motion](desktop.gif)

![Optional skyline studio](preview.png)

## Time and privacy

Ink completes a project every half hour and leaves a letter after six hours. The clock follows your Mac. On reopening, the simulation applies elapsed time to the last hobby, capped at seven days of work per absence. It writes the latest letter and keeps a short journal. No background agent runs after quitting.

**Learn my routine** is off by default. If enabled, a sample once per running minute checks session idle time. When idle for less than two minutes, the app maps the foreground bundle ID to a hobby using [a local list](src/life.rt). Development, media and reading apps accelerate tinkering, cinema and gardening respectively. Other apps add no hobby bonus. Fifteen active samples between 11 pm and 4 am count as a late night. After three consecutive late nights Ink takes a 20-minute trip.

The sandbox stores progress, hobby totals, recent journal events, night counters, preferences and thumbnails in Application Support. No bundle identifiers, screen contents or typed text are saved. No cloud service is used. **Forget my routine** disables routine learning and clears night counters while preserving creations and journal entries.

## Build

Follow the [Open Rattle setup](../../README.md#build-from-source-on-apple-silicon) for an Apple Silicon Mac running macOS 15 or later. From this directory run

```sh
./build.sh
open build/local/AnotherMe.app
```

This creates an ad hoc signed sandboxed app and a ZIP for local testing. Apple has not notarized the build. The build script runs `--test` on both binaries. Run `build/AnotherMe --playtest` in a graphical session for a scripted desktop and studio replay with separate ephemeral state. Test real Finder drops separately with an image you choose. Render a sample room with `build/AnotherMe --preview-night-zh`.

[Controller](src/main.rt) · [Simulation](src/life.rt) · [Cat animation](src/cat.rt) · [Studio](src/art.rt) · [Tests](src/checks.rt)

The controller uses RattleKit's `windows::MultiApp` for the room and its interactive overlay, `activity` for time and optional observations, `files::thumbnail_png` for the album and `sandbox::write_atomic` for state. All application code is Open Rattle.
