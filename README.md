# Raymarch tap

Homebrew tap for [Raymarch](https://github.com/SylvanFranklin/raymarch), a keyboard-driven launcher for macOS.

```sh
brew tap sylvanfranklin/raymarch
brew trust sylvanfranklin/raymarch   # newer Homebrew only loads casks from trusted taps
brew install --cask raymarch
```

Password manager plugin, raymarch-vault:

```sh
brew install sylvanfranklin/raymarch/raymarch-vault
```

Transcription plugin, [raymarch-transcribe](https://github.com/SylvanFranklin/raymarch-transcribe):

```sh
brew install sylvanfranklin/raymarch/raymarch-transcribe
```

[Raymarch Cursor FX](https://github.com/SylvanFranklin/raymarch-cursor-fx) adds six cursor effects. Use its menu bar picker or enable **cursor** in `raymarch:extensions` and run `cursor:effects`.

```sh
brew install --cask sylvanfranklin/raymarch/raymarch-cursor-fx
```

Raymarch, Vault and Transcribe update their packages with `make release`. The raymarch-vault binaries are releases of this repository. For Cursor FX, publish the universal ZIP from `make package` and update the version and SHA-256 in `Casks/raymarch-cursor-fx.rb`.
