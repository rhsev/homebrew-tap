class Grubber < Formula
  desc "Data retrieval for Markdown and other text files with metadata"
  homepage "https://github.com/rhsev/grubber"
  url "https://github.com/rhsev/grubber/archive/refs/tags/v0.22.0.tar.gz"
  sha256 "be81c5834f1b0924c0c00a0b8f1ba86eaa9f67b555c9640e49f6b03adb712d39"
  license "MIT"
  head "https://github.com/rhsev/grubber.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:)
    system "go", "build", *std_go_args(ldflags:, output: bin/"commenter"), "./cmd/commenter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/grubber --version")
  end
end
