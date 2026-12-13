class MarkTwin < Formula
  desc "Sync configuration between hosts from self-documenting Markdown files"
  homepage "https://github.com/rhsev/mark-twin"
  if Hardware::CPU.arm?
    url "https://github.com/rhsev/mark-twin/releases/download/v1.6.1/twin-macos-arm64"
    sha256 "e719ff204de0ef006eb18a54f85157f8841c9e83d75a3c8138f6d84e107b10d3"
  else
    url "https://github.com/rhsev/mark-twin/releases/download/v1.6.1/twin-macos-amd64"
    sha256 "6b0be22488a75c0e26110c57078b96fa0582b1723b75de86c1116e6a3784ea81"
  end
  version "1.6.1"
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
