# MyTube — Homebrew tap

```bash
brew install --cask mytube
```

or, without tapping first:

```bash
brew install --cask gvinianidzegivi/mytube/mytube
```

MyTube is a YouTube front end for macOS with downloads, an offline library,
queue, playlists and ad blocking. Source and releases live in
[gvinianidzegivi/MyTube](https://github.com/gvinianidzegivi/MyTube).

## Why Homebrew

MyTube is not signed with a paid Apple Developer ID, so a DMG opened from a
browser carries `com.apple.quarantine` and macOS refuses to open it ("Apple
could not verify…"). Homebrew and `curl` set no such attribute, so a cask
install — like the [install script](https://gvinianidzegivi.github.io/MyTube/install.sh) —
opens normally with no extra steps.

## Updating

`version :latest` means Homebrew needs an explicit flag to upgrade:

```bash
brew upgrade --cask --greedy mytube
```

Inside the app, the version badge next to the YouTube logo installs updates by
itself; Homebrew users can use either.

## Uninstalling

```bash
brew uninstall --cask mytube
brew uninstall --zap --cask mytube   # removes settings and caches too
```
