class RaymarchCursorFx < Formula
  desc "Click-through cursor effects for the menu bar and Raymarch"
  homepage "https://github.com/SylvanFranklin/raymarch-cursor-fx"
  url "https://github.com/SylvanFranklin/raymarch-cursor-fx/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "c4d139a4d3edc46f47d214a8220d7cbd544096cd57200ce63383975fee8d39e9"

  depends_on macos: :sonoma

  def install
    system "./build.sh"
    libexec.install "Raymarch Cursor FX.app"
    (bin/"raymarch-cursor-fx").write <<~SH
      #!/bin/sh
      exec /usr/bin/open -g "#{opt_libexec}/Raymarch Cursor FX.app"
    SH
  end

  def caveats
    <<~EOS
      Run raymarch-cursor-fx to open the menu bar picker.
      To control it from Raymarch, turn on cursor in raymarch:extensions.
    EOS
  end

  test do
    app = libexec/"Raymarch Cursor FX.app"
    assert_path_exists app/"Contents/Resources/Whip.wav"
    assert_path_exists app/"Contents/Resources/AppIcon.icns"
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
  end
end
