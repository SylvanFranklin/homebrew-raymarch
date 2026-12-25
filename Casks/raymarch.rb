cask "raymarch" do
  version "0.1.377"
  sha256 "36b066928873035d7ded3f2f02d8240facf294fcbd4ae939dfc2ede544f28293"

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
      brew install sylvanfranklin/raymarch/raymarch-cursor-fx
  EOS
end
