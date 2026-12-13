class Fileregister < Formula
  desc "Tagging and reference layer for files in plain text, with permanent ids"
  homepage "https://github.com/rhsev/fileregister"
  url "https://github.com/rhsev/fileregister/releases/download/v2.10.0/fileregister-macos-arm64.tar.gz"
  version "2.10.0"
  sha256 "dac55bab94b8742bae267f50900e5cb73ada86ffb4fd2157a178147db4248821"
  license "PolyForm-Noncommercial-1.0.0"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "rhsev/tap/fileanchor"
  depends_on "rhsev/tap/grubber"

  def install
    # The release bundle also carries fileanchor and grubber. Both come from
    # their own formulae here, so only register is taken from it.
    bin.install "register"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/register --version")
  end
end
