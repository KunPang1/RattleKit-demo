# Droply · Mac App Store draft

**English** | [简体中文](README.zh-CN.md)

- **Name**  Droply
- **Subtitle**  Capture, pin and collect
- **Keywords**  drag,drop,clipboard,zip,rename,batch,convert,image,shelf,preview,menu bar
- **Category**  Utilities

Collect files from different Finder windows in a floating tray. Press Space to check an image or document, then drag the whole stack into another app.

Turn pasted text into a file, resize a group of photos, preview numbered names or create one ZIP archive. Exports create copies and leave your originals in place.

Droply works locally without an account. The tray lasts for one session. Save pasted items before quitting.

Screenshots are copied automatically. Paste, annotate, pin or recognize text on this Mac. Clipboard history is optional and starts off.

## Review notes

Test screen access granted and denied, area and window selection, sampling colors, pasteboard permission, source exclusions and retention across launches.

Launch on an Apple Silicon Mac. Use the stacked trays in the menu bar if the panel is hidden. Click Add files and select two images. Press Space, use the arrows, then press Space to close Quick Look. Choose Images and export to a writable folder. Create ZIP uses Downloads by default. Turn on Ask where to save ZIP in Settings to choose a folder each time. Privacy policy is in the menu. No sign-in is needed.

## Before submission

- Confirm the name and bundle ID in App Store Connect. Check the build number, category and deployment target in [macos.json](../macos.json).
- Verify the [public privacy policy](https://github.com/KunPang1/RattleKit-demo/blob/main/apps/Droply/Privacy.txt) and [support page](https://github.com/KunPang1/RattleKit-demo/issues). Recheck the privacy answers and [manifest](../PrivacyInfo.xcprivacy) against the distribution binary and runtime dependencies.
- After a local build, run `store/screens.sh` on a 2x display. The ten 1440×900 images in `build/screenshots` combine real app previews with captions and sample files from OrbitPost. The previews use a solid background.
- Test external Finder drag-in and drag-out, clipboard images, file selection, Space, default Downloads and a custom destination on a clean account. Check temporary file cleanup after quitting.
- Validate and upload the signed installer. Select the processed build for the Mac App Store version. Confirm free pricing and availability in eligible regions before submitting for review.
