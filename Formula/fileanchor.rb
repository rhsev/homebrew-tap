class Fileanchor < Formula
  desc "Small metadata engine that gives files a durable identity"
  homepage "https://github.com/rhsev/fileanchor"
  url "https://github.com/rhsev/fileanchor/archive/refs/tags/1.6.0.tar.gz"
  sha256 "8462660eb1a2923ab13b367427f9b521f3ccede1685feaa992e8600731c24ca3"
  license "PolyForm-Noncommercial-1.0.0"
  head "https://github.com/rhsev/fileanchor.git", branch: "main"

  depends_on macos: :ventura

  def install
    # Built with the Swift compiler of the Command Line Tools.
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "fileanchor"
    bin.install ".build/release/fileanchor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fileanchor --version")
  end
end
