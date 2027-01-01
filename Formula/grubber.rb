class Grubber < Formula
  desc "Data retrieval for Markdown and other text files with metadata"
  homepage "https://github.com/rhsev/grubber"
  if Hardware::CPU.arm?
    url "https://github.com/rhsev/grubber/releases/download/v0.22.2/grubber-macos-arm64"
    sha256 "4370f0ec853c143bfd300a34fd14948e6648406ab4feadb3109d417419d70354"
  else
    url "https://github.com/rhsev/grubber/releases/download/v0.22.2/grubber-macos-amd64"
    sha256 "28e632d4aa5d4e0aad22c9d6af161c7319a78538cf029ce181d78f7075bebaba"
  end
  version "0.22.2"
  license "MIT"

  depends_on :macos

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "grubber-macos-#{arch}" => "grubber"
    chmod 0755, bin/"grubber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grubber --version")
  end
end
