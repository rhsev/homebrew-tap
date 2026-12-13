class MarkTwin < Formula
  desc "Sync configuration between hosts from self-documenting Markdown files"
  homepage "https://github.com/rhsev/mark-twin"
  if Hardware::CPU.arm?
    url "https://github.com/rhsev/mark-twin/releases/download/v1.6.2/twin-macos-arm64"
    sha256 "e8f1505e2f14fc7681465475a39bd0ee947039b3e3afa00b6ff956f6bc6b3b61"
  else
    url "https://github.com/rhsev/mark-twin/releases/download/v1.6.2/twin-macos-amd64"
    sha256 "661957cdde7416c0389c9bc04367711422a061498bb9914709a0a168eea9ec01"
  end
  version "1.6.2"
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
