cask "raymarch-cursor-fx" do
  version "0.1.0"
  sha256 "ac8e93069f4fc01aed67188d10c55b34add93ead685d22cb480ff0e8751ce457"

  url "https://github.com/SylvanFranklin/raymarch-cursor-fx/releases/download/v#{version}/Raymarch-Cursor-FX-#{version}.zip"
  name "Raymarch Cursor FX"
  desc "Click-through cursor effects for the menu bar and Raymarch"
  homepage "https://github.com/SylvanFranklin/raymarch-cursor-fx"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Raymarch Cursor FX.app"

  uninstall quit: "dev.raymarch.CursorFX"

  zap trash: "~/Library/Preferences/dev.raymarch.CursorFX.plist"

  caveats <<~EOS
    Open Raymarch Cursor FX from Applications to use its menu bar picker.
    To control it from Raymarch, turn on cursor in raymarch:extensions.
  EOS
end
