cask "raymarch" do
  version "0.1.180"
  sha256 "3e1fc18a06a9f321172005a2ec0a6c7d1557ac9a97c481b5bf2f23985aa880d9"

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
