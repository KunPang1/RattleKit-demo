# Droply 2.0

**English** | [简体中文](README.zh-CN.md)

A menu bar app built with Open Rattle and RattleKit for Apple Silicon and macOS 15 or later. It retains the original DropDock bundle identifier.

<img src="preview.png" width="310" alt="Tray"> <img src="shots.png" width="310" alt="Captures"> <img src="clips.png" width="310" alt="Clipboard">

The live panel uses regular Liquid Glass on macOS 26 or later and a visual effect material on earlier systems. The previews use solid backgrounds because the actual effect depends on what is behind the window.

## Capture, pin and collect

| Shortcut | Action |
| --- | --- |
| ⌃⌥D | Show or hide the panel |
| ⌃⌥S | Drag to capture and copy. Press ⌘V to paste or Esc to cancel selection. |
| ⌃⌥V | Open clipboard history |
| ⌃⌥P | Pin an image or text from the clipboard |

- **Captures** offers area, window and display capture. Display targets the screen under the pointer. macOS asks for screen access on first use. Each shot goes straight to the system clipboard, even with clipboard history off. When you start in another app, wait for the copy confirmation and press ⌘V there. In Captures, use the arrows to select an image, ⌘C to copy, ⌘S to save, ⌘P to pin, ⌘E to edit or Space to collect. Edit adds arrows, boxes, pen strokes, text, mosaic or a crop. Use ⌘Z and ⇧⌘Z to undo and redo. Done saves and copies the annotated image. The original remains in history.
- **Pins** float independently. Hover for controls, drag to move, scroll for opacity, ⌘-scroll to zoom and ⌥-drag to share. Use Restore pins in the menu bar to turn off click-through.
- **Clipboard** starts off. Enable it to remember new text, links, images and file paths. Press ⌘F to search, star a favorite, double-click to copy or press Space to collect. Text copies as plain text for ⌘V. File paths do not grant ongoing sandbox access. You may need to select files again after restarting.
- **OCR and color** run locally. OCR copies English and Simplified Chinese text. Droply prepares Vision in the background with synthetic text at launch. If you start early, the footer shows the current phase and elapsed time. Large uniform margins can be skipped. Empty cropped results retry the full image. Repeated scans reuse text in memory. A newer clipboard item takes priority over a late result. The eyedropper shows HEX and RGB and copies HEX.
- **History settings** lets you exclude apps, clear each stream and choose one, seven or thirty days. Each stream holds up to 200 entries and 128 MiB. Favorites do not expire. Polling can miss rapid copies and source filtering may miss sensitive data. Pause before copying secrets. See [privacy details](Privacy.txt).
- **Multi-select** with the checklist beside the tray count. Check individual items for dragging, copying, numbering, conversion or ZIP export.

## Settings and shortcuts

Open the gear, press **⌘,** while the panel is active, or choose **Settings…** in the menu bar. Changes apply immediately and persist on this Mac.

- **Appearance** follows the system by default. Choose Light or Dark to override it in Droply.
- **Language** switches the app and tray menu between English (default) and Simplified Chinese. System file dialogs keep the macOS language.
- **Reveal at right edge** controls whether dragging a file to the edge opens the panel.
- **Ask where to save ZIP** prompts for a destination instead of automatically using Downloads.

The menu bar icon and **…** share a shortcut menu for visibility, adding, pasting, copying, ZIP export, clearing, appearance, settings, help and quitting.

## Move files between workspaces

Images from Finder or the clipboard show a thumbnail in the tray and export previews. Other files and unreadable images keep their Finder icons.

1. Drag files from Finder toward the right edge of a display, then drop them inside the panel. You can also click **Add files** (⌘O) or **Paste** (⌘V).
2. Drag a row to copy one item, or drag **Drag all** to copy the entire collection. Select a row by clicking it or using the arrow keys. Press **Space** for Quick Look and use the arrow keys to switch files. **Space** or **Esc** closes the preview. Double-click also opens Quick Look. Use **… → Show in Finder** to locate a selected original. This action is disabled for temporary files. Click the stack header or press ⌘C to put all file URLs on the clipboard.
3. Click × to remove one entry or **Clear** to empty the tray. Neither operation deletes the original files. Scroll or use the arrows for more than four items.

Drag the title area to move the panel. Esc or the minus button hides it. Control–Option–D toggles the panel. If the shortcut is already taken, use **Show / Hide Droply** in the menu bar. Choose **Quit Droply** or press ⌘Q to quit.

Clicking the empty drop area does nothing. The file picker starts in Downloads and remembers the last non-temporary folder during this session.

## Export copies

Exports stay in the background. Use the link at the bottom of the tray to reveal the latest saved output in Finder.

- **Rename** lets you edit a prefix and preview numbered names. Choose a destination to save the copies in a new folder.
- **Images** filters individual image files by extension. Click the fields to cycle through JPEG or PNG, long edge and JPEG quality. This exports still images. Use the original size to skip resizing.
- **Create ZIP** writes a new archive in Downloads by default. Output collisions receive numeric suffixes. The staging directory needs enough space for a copy of the inputs and the archive. A destination inside an input folder is rejected.

The tray holds paths in memory. Moving or deleting an original can invalidate its entry. Text and links become temporary UTF-8 files and images become PNGs. **Copy these files out before quitting.** A normal quit removes temporary files. A crash or forced quit may leave them in the system temporary directory. The application does not save the tray across launches.

## Build

Follow the [setup guide](../../README.md) for Open Rattle and the [RattleKit submodule](../../vendor/RattleKit). The local build runs the tray checks before packaging and inside the sandboxed app. Set `RATTLEKIT` to an absolute path to test a different checkout.

From the repository root, quit any running copy of Droply and run

```sh
git submodule update --init --recursive
cd apps/Droply
./build.sh
open build/local/Droply.app
```

For repeated screenshot testing with an Apple Development certificate, use `./build.sh development` and open `build/development/Droply Dev.app`. Quit other copies first so they release global shortcuts. Authorize **Droply Dev** for Screen & System Audio Recording, then quit and reopen it. This variant has separate preferences and history. Keep using the same signing identity when rebuilding. The default ad hoc signature can change with each build, so a permission switch left on for a previous build can be misleading.

The default build uses a separate sandbox test ID ending in `.sandbox`. Open the app directly. The unsigned installer beside it is for local testing only. Choose **Privacy policy** in the menu bar or **…** to read the [bundled policy](Privacy.txt).

## Store builds

The [configuration](macos.json) requests read and write access to user-selected items and Downloads. Downloads enables the default ZIP destination. Conversion, copying and ZIP run entirely in process. ZIP rejects symlinks and special files. There are no network entitlements.

Configure distribution signing as described in [RattleKit](../../vendor/RattleKit/README.md), then run `./build.sh testflight` or `./build.sh store`. Neither command uploads. See the [store listing and verification checklist](store/README.md). Run `bin/test` from the framework checkout for the sandbox boundary tests.

For Xcode automatic signing, set `RK_TEAM_ID` and run `./build.sh archive`. Export `build/archive/Droply.xcarchive` using the framework example with the archive name changed to Droply. This allows Xcode to manage signing resources on your developer account.
