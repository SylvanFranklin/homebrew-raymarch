cask "raymarch" do
  version "0.1.338"
  sha256 "3bb9ca26d3e148fb3521478b49642babd84f1a3af81988a302acb12b8db4fb63"

  url "https://github.com/SylvanFranklin/raymarch/releases/download/v#{version}/Raymarch-#{version}.zip"
  name "Raymarch"
  desc "Fast, keyboard-driven launcher configured with TOML"
  homepage "https://github.com/SylvanFranklin/raymarch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Raymarch.app"

  # The app is signed ad hoc, not notarized: without this Gatekeeper refuses to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Raymarch.app"], must_succeed: false
  end

  uninstall quit: "dev.raymarch.Raymarch"

  zap trash: [
    "~/.config/raymarch",
    "~/.local/share/raymarch",
  ]

  caveats <<~EOS
    Passwords and dictation are plugins. Install the ones you use:
      brew install sylvanfranklin/raymarch/raymarch-vault
      brew install sylvanfranklin/raymarch/raymarch-transcribe
  EOS
end
