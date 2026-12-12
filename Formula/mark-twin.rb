class MarkTwin < Formula
  desc "Sync configuration between hosts from self-documenting Markdown files"
  homepage "https://github.com/rhsev/mark-twin"
  url "https://github.com/rhsev/mark-twin/archive/refs/tags/v1.6.1.tar.gz"
  sha256 "ea18d3d008d502317f25162dff9b0b4d56c991e1ebe6e46778a8baba80e72c48"
  license "MIT"
  head "https://github.com/rhsev/mark-twin.git", branch: "main"

  depends_on "go" => :build
  depends_on "rhsev/tap/grubber"

  def install
    ldflags = "-s -w -X github.com/rhsev/mark-twin/internal/twin.Build=#{time.iso8601}"
    system "go", "build", *std_go_args(ldflags:, output: bin/"twin"), "./cmd/twin"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twin --version")
  end
end
