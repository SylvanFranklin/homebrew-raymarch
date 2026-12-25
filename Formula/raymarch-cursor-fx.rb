class RaymarchCursorFx < Formula
  desc "Click-through cursor effects for the menu bar and Raymarch"
  homepage "https://github.com/SylvanFranklin/raymarch-cursor-fx"
  url "https://github.com/SylvanFranklin/raymarch-cursor-fx/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7869988f2174049e7c175b2ecf1dfce461a5005d139e6360b23c9432bbdc02e2"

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
