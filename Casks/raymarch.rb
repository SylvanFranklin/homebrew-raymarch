cask "raymarch" do
  version "0.1.144"
  sha256 "f95261f788a1dbd319a332379e8e6c5b495d3102b911ad1cc8ec3eb0c2c77a79"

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
end
