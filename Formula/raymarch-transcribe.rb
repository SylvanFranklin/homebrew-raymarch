class RaymarchTranscribe < Formula
  desc "On-device speech to text for Raymarch with Phonon-2 and NVIDIA Parakeet TDT v3"
  homepage "https://github.com/SylvanFranklin/raymarch-transcribe"
  url "https://github.com/SylvanFranklin/raymarch-transcribe/releases/download/v0.2.0/raymarch-transcribe-0.2.0-arm64.tar.gz"
  version "0.2.0"
  sha256 "35e13bebb63d4ce844318255417066e407d6f1624fbbe95f5c2de90c2d270e5e"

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
