class RaymarchVault < Formula
  desc "Password manager plugin for Raymarch, synced inside your tailnet"
  homepage "https://github.com/SylvanFranklin/homebrew-raymarch"
  url "https://github.com/SylvanFranklin/homebrew-raymarch/releases/download/raymarch-vault-0.1.0/raymarch-vault-0.1.0-arm64.tar.gz"
  version "0.1.0"
  sha256 "d5aea71f577b5157840de00e767ba7e27382ac8f3a95c6ee5ed4d9811ac66794"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "raymarch-vault"
  end

  test do
    assert_match "usage: raymarch-vault", shell_output("#{bin}/raymarch-vault --help")
  end
end
