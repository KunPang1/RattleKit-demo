# Another Me

**English** | [简体中文](README.zh-CN.md)

Ink lives at the edge of your Mac desktop. Double-click the cat to visit the island. Close it with × to return to work.

[**Download Another Me 1.0.0 for Apple Silicon (ZIP, 0.85 MB)**](https://github.com/KunPang1/RattleKit-demo/releases/download/anotherme-v1.0.0/AnotherMe-1.0.0-macOS-arm64.zip) · [Release notes and SHA-256](https://github.com/KunPang1/RattleKit-demo/releases/tag/anotherme-v1.0.0)

Requires an Apple Silicon Mac running macOS 15 or later. Unzip the download, move `AnotherMe.app` to Applications and open it. No Rattle installation is required. Right-click Ink or click the paw in the menu bar to switch languages.

This build uses an ad hoc signature and has not been notarized by Apple. If macOS cannot verify the developer, see [Apple’s instructions](https://support.apple.com/en-us/102445). Only open software you trust.

![Ink walking, carrying a gear, listening and napping](desktop.gif)

## Pet library

The 1.1.0 source build includes the library. The 1.0.0 download above predates it.

Right-click your pet or click the paw in the menu bar and choose **Pet library**. Preview actions with the buttons above the cards. Click a card to change the look on the desktop, island and in the studio. The selection survives restarts and keeps your island, journal and photos intact.

- Choose a black cat, fox, rabbit, Shiba, robot or owl.
- Drop the [original Lumen jellyfish pack](samples/Lumen.zip) into the library, or use **Import look** to select a ZIP, folder or image. A full PNG or WebP sheet measures 1536 × 1872 pixels with eight columns and nine rows of 192 × 208 cells. Idle, right, left, wave, jump, oops, rest, work and check use 6, 8, 8, 4, 5, 8, 6, 6 and 6 frames respectively.
- For ZIPs and folders, name the sheet `spritesheet.webp` or `spritesheet.png`. Files are limited to 32 MiB. Drop a regular PNG or WebP into the library to use a still with simple movement and bounce. Dropping a regular photo on the desktop pet still adds it to your album.
- The app stores a local copy and remembers your selection. Removing a custom look restores the black cat and leaves the original file untouched.

![Pet library](library.png)

## Your first visit

Start with a tent. Tap a sparkle by the crates, trees or pier. Ink fetches spare parts, pine cones or fireflies. Each spot yields one find per day. These finds build the island without adding activity time. On the first visit the next day, Ink brings a keepsake from yesterday. Local dates and the island seed drive simulated seasons and weather.

- Scroll or pinch to zoom and drag to explore. The buttons on the right zoom or reset the view.
- Use the arrows beside the date to revisit recorded days. The lower strip shows cumulative activity. Click a district for its daily increment and click again to reset.
- Try **Preview · 24s** to see a year of seasons. Sample time stays out of your history.
- Right-click Ink or use the paw menu to change languages. After enabling **Dim & pass clicks through**, use the paw menu to restore interaction.

![A developed island with sample data](museum.png)

## Time Museum

**Local tracking starts off** and is independent of **Learn my routine**. When enabled, the app checks the foreground app category, idle time and player output about every 15 seconds. An interval counts only when both samples match. It skips long gaps, restarts and midnight boundaries.

- Work in Xcode, VS Code or Terminal to expand the factory. Coding stops counting after two idle minutes.
- Read in Books, Preview or Obsidian to grow a forest. Reading stops counting after five idle minutes. Browsers are excluded unless you choose to count all supported browser time under **Time Museum**.
- Active output streams from players such as Apple Music, Spotify and QQ Music light lamps even during coding or reading. Silent streams may count. Browser audio and some players may be missed. No sound is recorded and no track metadata is read.

Time is estimated using a [local app list](src/city.rt). At growth milestones Ink carries supplies home. Pet Ink to finish a delivery early. The music animation uses a simulated pulse without analyzing audio. The sandbox file `museum.bin` stores the island seed, preferences, daily durations, discoveries, pending supplies and greeting date. Days beyond the last 366 active days fold into totals. Use **Time Museum → Erase city** to reset the island and stop timing while keeping Ink, photos and the journal. Earlier city saves load automatically.

## Desktop controls

While wandering, Ink looks for a perch above the front window or an open side margin, fades over a busy screen and steps aside when the pointer passes nearby. This uses transient pointer and window geometry. It saves no paths or screenshots. Turn off perching under **Play & explore**.

- Click to pet Ink. Drag to put the cat in one place. Right-click Ink or click the paw in the menu bar to enable **Play & explore → Wander** again. **Call to screen edge** brings Ink back into view.
- Choose **Fish for a star** to collect a star automatically after 14 seconds. Choose **Take a nap** to rest, then click the cat to wake it.
- Drop photos directly on Ink. The album holds six local thumbnails up to 512 pixels per side. Originals stay untouched. Use the menu to open the album, journal or preferences and change languages.
- **Open studio** brings up the optional skyline view. Click the desk, skyline or plants to develop a hobby. Toast joins the studio after nine projects. Press **J** for the journal, **L** for language and **Space** to hide the studio.
- Closing the studio leaves Ink running. Use the paw menu and **Quit Another Me** to exit.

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

[Companion](src/companion.rt) · [Island](src/island.rt) · [Controller](src/main.rt) · [Simulation](src/life.rt) · [Cat animation](src/cat.rt) · [Studio](src/art.rt) · [Tests](src/checks.rt)

The controller uses RattleKit's `windows::MultiApp` for the room and its interactive overlay, `activity` for time and optional observations, `files::thumbnail_png` for the album and `sandbox::write_atomic` for state. All application code is Open Rattle.
