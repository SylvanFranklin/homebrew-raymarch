class RaymarchTranscribe < Formula
  desc "On-device speech to text for Raymarch with NVIDIA Parakeet TDT v3"
  homepage "https://github.com/SylvanFranklin/raymarch-transcribe"
  url "https://github.com/SylvanFranklin/raymarch-transcribe/releases/download/v0.1.0/raymarch-transcribe-0.1.0-arm64.tar.gz"
  version "0.1.0"
  sha256 "b7cd5da42bce083cb570a646eecf80a633ff9f7116262b75911abc9be350b521"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "raymarch-transcribe"
  end

  test do
    assert_match "raymarch-transcribe", shell_output("#{bin}/raymarch-transcribe path")
  end
end
