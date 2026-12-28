class AlbumKit < Formula
  desc "Photo albums from a Markdown note, for a Hugo website or as a folder"
  homepage "https://github.com/rhsev/album-kit"
  url "https://github.com/rhsev/album-kit/releases/download/v0.1.0/album-kit-macos-arm64"
  version "0.1.0"
  sha256 "a36ce862b1f2aa82542ce4ef83c66fdde2e1559fa9ff7ff91d17f6bfc7a091ce"
  license "MIT"

  depends_on arch: :arm64
  depends_on "hugo"
  depends_on :macos
  depends_on "rhsev/tap/fileregister"

  def install
    bin.install "album-kit-macos-arm64" => "album-kit"
    chmod 0755, bin/"album-kit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/album-kit --version")
  end
end
