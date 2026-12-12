class Fileanchor < Formula
  desc "Small metadata engine that gives files a durable identity"
  homepage "https://github.com/rhsev/fileanchor"
  url "https://github.com/rhsev/fileanchor/archive/refs/tags/1.6.0.tar.gz"
  sha256 "8462660eb1a2923ab13b367427f9b521f3ccede1685feaa992e8600731c24ca3"
  license "PolyForm-Noncommercial-1.0.0"
  head "https://github.com/rhsev/fileanchor.git", branch: "main"

  on_macos do
    depends_on macos: :ventura
  end

  on_linux do
    depends_on "go" => :build
  end

  def install
    if OS.mac?
      # The macOS engine is Swift and builds with the Command Line Tools.
      system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "fileanchor"
      bin.install ".build/release/fileanchor"
    else
      # The Linux engine is Go and follows the same wire protocol.
      ldflags = "-s -w -X main.version=#{version}"
      system "go", "build", *std_go_args(ldflags:), "./linux"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fileanchor --version")
  end
end
