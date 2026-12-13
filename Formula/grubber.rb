class Grubber < Formula
  desc "Data retrieval for Markdown and other text files with metadata"
  homepage "https://github.com/rhsev/grubber"
  if Hardware::CPU.arm?
    url "https://github.com/rhsev/grubber/releases/download/v0.22.1/grubber-macos-arm64"
    sha256 "a2d5f055503f045418b9da4af9d630b61baeaf328e4f6e0c7bd450b6e8f08af1"
  else
    url "https://github.com/rhsev/grubber/releases/download/v0.22.1/grubber-macos-amd64"
    sha256 "e11103913eb9a099a7b5890d2bda293174c575b688029371decc699367bcce7a"
  end
  version "0.22.1"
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
