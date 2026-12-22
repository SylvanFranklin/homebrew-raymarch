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

Releases are published with `make release` in each repository, which updates `Casks/raymarch.rb`,
`Formula/raymarch-vault.rb` or `Formula/raymarch-transcribe.rb`. The raymarch-vault binaries are releases of this repository.
