class Fileregister < Formula
  desc "Tagging and reference layer for files in plain text, with permanent ids"
  homepage "https://github.com/rhsev/fileregister"
  url "https://github.com/rhsev/fileregister/releases/download/v2.11.0/fileregister-macos-arm64.tar.gz"
  version "2.11.0"
  sha256 "4a8f754cac4ecf6b4bf6f1043ec6d87189d48636436ca0ea1477ad476ed4a55c"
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
