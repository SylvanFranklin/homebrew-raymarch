# Raymarch tap

Homebrew tap for [Raymarch](https://github.com/SylvanFranklin/raymarch), a keyboard-driven launcher for macOS.

```sh
brew tap sylvanfranklin/raymarch
brew trust sylvanfranklin/raymarch   # newer Homebrew only loads casks from trusted taps
brew install --cask raymarch
```

Releases are published with `make release` in the Raymarch repository, which updates `Casks/raymarch.rb`.
