class Grubber < Formula
  desc "Data retrieval for Markdown and other text files with metadata"
  homepage "https://github.com/rhsev/grubber"
  if Hardware::CPU.arm?
    url "https://github.com/rhsev/grubber/releases/download/v0.22.0/grubber-macos-arm64"
    sha256 "395ccb6304ddd8d5f633eebd605edf250150bdaca53cbd28b526f150bf67ba62"
  else
    url "https://github.com/rhsev/grubber/releases/download/v0.22.0/grubber-macos-amd64"
    sha256 "454e1f17b223695018e772b060ac6f6b66bf58211fb6a4aa43f260035e7f38e8"
  end
  version "0.22.0"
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
