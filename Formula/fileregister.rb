class Fileregister < Formula
  desc "Tagging and reference layer for files in plain text, with permanent ids"
  homepage "https://github.com/rhsev/fileregister"
  url "https://github.com/rhsev/fileregister/archive/refs/tags/v2.10.0.tar.gz"
  sha256 "26e56d824ced8e17ea8b3ed02f8983ca0707937c90c06afb7b7ced452ae92fdf"
  license "PolyForm-Noncommercial-1.0.0"
  head "https://github.com/rhsev/fileregister.git", branch: "main"

  depends_on "go" => :build
  depends_on "rhsev/tap/fileanchor"
  depends_on "rhsev/tap/grubber"

  def install
    ldflags = "-s -w -X main.registerVersion=#{version}"
    system "go", "build", *std_go_args(ldflags:, output: bin/"register"), "./cmd/register"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/register --version")
  end
end
