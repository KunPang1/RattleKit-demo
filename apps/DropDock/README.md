# DropDock

**English** | [简体中文](README.zh-CN.md)

A temporary file shelf for Apple Silicon Macs, built in Rattle with RattleKit. Open `DropDock.app` and look for the stacked trays in the menu bar. The app works locally and has no account or network service.

<img src="preview.png" width="350" alt="File tray"> <img src="settings.png" width="350" alt="Settings in dark mode">

The live panel uses regular Liquid Glass on macOS 26 or later and a visual effect material on earlier systems. The previews use solid backgrounds because the actual effect depends on what is behind the window.

## Settings and shortcuts

Open the gear, press **⌘,** while the panel is active, or choose **Settings…** in the menu bar. Changes apply immediately and persist on this Mac.

- **Appearance** follows the system by default. Choose Light or Dark to override it in DropDock.
- **Language** switches the app and tray menu between English (default) and Simplified Chinese. System file dialogs keep the macOS language.
- **Reveal at right edge** controls whether dragging a file to the edge opens the panel.
- **Ask where to save ZIP** prompts for a destination instead of automatically using Downloads.

The menu bar icon and **…** share a shortcut menu for visibility, adding, pasting, copying, ZIP export, clearing, appearance, settings, help and quitting.

## Move files between workspaces

Images from Finder or the clipboard show a thumbnail in the tray and export previews. Other files and unreadable images keep their Finder icons.

1. Drag files from Finder toward the right edge of a display, then drop them inside the panel. You can also click **Add files** (⌘O) or **Paste** (⌘V).
2. Drag a row to copy one item, or drag **Drag all** to copy the entire collection. Select a row by clicking it or using the arrow keys. Press **Space** for Quick Look and use the arrow keys to switch files. **Space** or **Esc** closes the preview. Double-click also opens Quick Look. Use **… → Show in Finder** to locate a selected original. This action is disabled for temporary files. Click the stack header or press ⌘C to put all file URLs on the clipboard.
3. Click × to remove one entry or **Clear** to empty the tray. Neither operation deletes the original files. Scroll or use the arrows for more than four items.

Drag the title area to move the panel. Esc or the minus button hides it. Control–Option–D toggles the panel. If the shortcut is already taken, use **Show / Hide DropDock** in the menu bar. Choose **Quit DropDock** or press ⌘Q to quit.

Clicking the empty drop area does nothing. The file picker starts in Downloads and remembers the last non-temporary folder during this session.

## Export copies

Exports stay in the background. Use the link at the bottom of the tray to reveal the latest saved output in Finder.

- **Rename** lets you edit a prefix and preview numbered names. Choose a destination to save the copies in a new folder.
- **Images** filters individual image files by extension. Click the fields to cycle through JPEG or PNG, long edge and JPEG quality. This exports still images. Use the original size to skip resizing.
- **Create ZIP** writes a new archive in Downloads by default. Output collisions receive numeric suffixes. The staging directory needs enough space for a copy of the inputs and the archive. A destination inside an input folder is rejected.

The tray holds paths in memory. Moving or deleting an original can invalidate its entry. Paste reads the clipboard only on request. Text and links become temporary UTF-8 files and images become PNGs. **Copy these files out before quitting.** A normal quit removes temporary files. A crash or forced quit may leave them in the system temporary directory. The application does not save the tray across launches.

## Build

Use Apple Command Line Tools and the [Rattle MPE 2026-12-23c toolchain](https://github.com/punnerud/rattle-mpe/releases/tag/rattle-native-aarch64-macos-2026-12-23c) with its standard library in a graphical macOS session. Set `RATTLE_MAC` if `rattle-mac` is outside your PATH. The build uses the pinned [RattleKit](../../vendor/RattleKit) submodule and runs the tray checks before packaging. Set `RATTLEKIT` to an absolute path to test a different checkout.

From the repository root, quit any running copy of DropDock and run

```sh
git submodule update --init --recursive
cd apps/DropDock
./build.sh
open DropDock.app
```

For the library tests, run `bin/test` from the matching RattleKit directory. The binary is locally signed and has no Apple notarization. The build uses macOS system utilities for the app icon. Export jobs use the system's ditto and sips without a shell.
