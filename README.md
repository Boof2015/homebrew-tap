# homebrew-tap

Homebrew packages maintained by Boof2015.

## Available packages

| Package                                    | Description                                                                                                | Platform             |
| ------------------------------------------ | ---------------------------------------------------------------------------------------------------------- | -------------------- |
| [Astra](https://github.com/Boof2015/astra) | Audiophile music player with gapless playback, parametric EQ, AutoEQ import, and real-time DSP visualizers | macOS, Apple Silicon |

## Installation

```sh
brew install --cask boof2015/tap/astra-music
```

### First launch

Astra is currently distributed without Apple notarization.
macOS may prevent the application from opening on first launch.
If you would like to make Astra easier to install for everyone, consider supporting development:
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-ff5e5b?logo=ko-fi&logoColor=white)](https://ko-fi.com/boof2015)

If you trust the application, follow Apple's [instructions for opening an app from an unidentified developer](https://support.apple.com/en-us/102445).

## Updating

```sh
brew update
brew upgrade --cask boof2015/tap/astra-music
```

## Uninstallation

To uninstall Astra while preserving your settings and library data, run:

```sh
brew uninstall --cask boof2015/tap/astra-music
```

To uninstall Astra and remove its associated application data, run:

```sh
brew uninstall --cask --zap boof2015/tap/astra-music
```

To remove this tap after uninstalling its packages:

```sh
brew untap boof2015/tap
```

### Clean reinstallation

To reinstall Astra with its default configuration, run:

```sh
brew reinstall --cask --zap boof2015/tap/astra-music
```

> [!WARNING]
> Using `--zap` removes Astra's local application data, which may include playlists, listening history, ratings and custom presets. Back up any data you wish to retain before proceeding. Music files stored in your regular music directories are unaffected.

## Maintenance

Check for new upstream releases:

```sh
brew livecheck --cask boof2015/tap/astra-music
```

When a new release becomes available, update the version and SHA-256 checksum in `Casks/astra-music.rb`.

Validate the changes before submitting a pull request:

```sh
brew style --cask boof2015/tap/astra-music
brew audit --cask --online boof2015/tap/astra-music
brew fetch --cask boof2015/tap/astra-music
```
