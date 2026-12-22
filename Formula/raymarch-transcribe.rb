class RaymarchTranscribe < Formula
  desc "On-device speech to text for Raymarch with Phonon-2 and NVIDIA Parakeet TDT v3"
  homepage "https://github.com/SylvanFranklin/raymarch-transcribe"
  url "https://github.com/SylvanFranklin/raymarch-transcribe/releases/download/v0.3.0/raymarch-transcribe-0.3.0-arm64.tar.gz"
  version "0.3.0"
  sha256 "8872424955fb4143f5b99354e88188eb556d8eaa3b7a7ebf684187dfe1cb4b54"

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
