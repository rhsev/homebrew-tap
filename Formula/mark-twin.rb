class MarkTwin < Formula
  desc "Sync configuration between hosts from self-documenting Markdown files"
  homepage "https://github.com/rhsev/mark-twin"
  if Hardware::CPU.arm?
    url "https://github.com/rhsev/mark-twin/releases/download/v1.7.0/twin-macos-arm64"
    sha256 "b082241218b710f5e1c035ecc4d01a911a4c369fd934f75be300687bc42b488b"
  else
    url "https://github.com/rhsev/mark-twin/releases/download/v1.7.0/twin-macos-amd64"
    sha256 "9e96863f397f7e020c1982e326b478611170a148e516a2a55c56c62e4a782ce0"
  end
  version "1.7.0"
  license "MIT"

  depends_on :macos
  depends_on "rhsev/tap/grubber"

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "twin-macos-#{arch}" => "twin"
    chmod 0755, bin/"twin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twin --version")
  end
end
