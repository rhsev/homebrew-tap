class AlbumKit < Formula
  desc "Photo albums from a Markdown note, for a Hugo website or a document"
  homepage "https://github.com/rhsev/album-kit"
  url "https://github.com/rhsev/album-kit/releases/download/v0.1.1/album-kit-macos-arm64"
  version "0.1.1"
  sha256 "aae16e3e70ed0bdbbb896f210ed72f029966f796848063e4fe947135387c8ab6"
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
