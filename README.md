# homebrew-taktlicht

Homebrew tap for [Taktlicht](https://github.com/waschmittel/taktlicht), a minimalist OLED-first real-time
music visualizer and screensaver for macOS.

## Install

Two variants are available (they both install `/Applications/Taktlicht.app` and conflict with each other):

### Standalone app (no Screen Saver extension)

```sh
brew install waschmittel/taktlicht/taktlicht
```

### App + macOS Screen Saver

```sh
brew install waschmittel/taktlicht/taktlicht-screensaver
```

Or tap once first:

```sh
brew tap waschmittel/taktlicht
brew install taktlicht              # standalone app
# or
brew install taktlicht-screensaver  # app + Screen Saver
```

Requires macOS 14.2 or newer (Apple Silicon).

### After installing

- **First launch:** Open `Taktlicht.app` once (`open -a Taktlicht`) and grant **System Audio Recording**
  permission when prompted so it can react to your Mac's audio.
- **Screen Saver (`taktlicht-screensaver`):** Opening `Taktlicht.app` once registers the modern Screen Saver
  extension. Pick **Taktlicht** in **System Settings > Wallpaper > Screen Saver** (macOS 26) or
  **System Settings > Screen Saver** (macOS 14 / 15). After an upgrade, run `killall WallpaperAgent`.
- **Live audio in the Screen Saver:** macOS sandboxes Screen Savers from capturing system audio directly.
  Run `/Applications/Taktlicht.app/Contents/MacOS/taktlicht --audio-bridge` (or use
  `./scripts/install-macos-saver.sh --with-audio-bridge` from the main repo) to stream live system audio
  locally to the Screen Saver.

Neither variant is signed with an Apple Developer ID, so the casks automatically remove the download
quarantine flag during installation.

The casks in `Casks/` are **generated** by the release workflow of
[taktlicht](https://github.com/waschmittel/taktlicht) whenever a `v*` tag is pushed there (new version
and checksums). Do not edit them by hand; fix the workflow instead.

## One-time setup

The workflow pushes to this repository with a token stored in the *taktlicht* repository secrets as
`HOMEBREW_TAP_TOKEN`: a fine-grained personal access token with **Contents: read and write** on this
repository only.
