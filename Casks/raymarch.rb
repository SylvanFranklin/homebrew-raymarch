cask "raymarch" do
  version "0.1.368"
  sha256 "d7b297fedba130cfba32f791e6598283ba7b50dc82cdde580ef71abb30efe6f3"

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
    Install the optional companions you use:
      brew install sylvanfranklin/raymarch/raymarch-vault
      brew install sylvanfranklin/raymarch/raymarch-transcribe
      brew install --cask sylvanfranklin/raymarch/raymarch-cursor-fx
  EOS
end
