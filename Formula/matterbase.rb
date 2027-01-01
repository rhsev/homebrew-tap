class Matterbase < Formula
  desc "Table view on frontmatter and YAML records in Markdown notes"
  homepage "https://github.com/rhsev/matterbase"
  if Hardware::CPU.arm?
    url "https://github.com/rhsev/matterbase/releases/download/v0.11.1/matterbase-macos-arm64"
    sha256 "acb4bf1651d33ed29ad7b72bef5b6ecf5ea01e2dde9cf70eed24290ae4fbaaef"
  else
    url "https://github.com/rhsev/matterbase/releases/download/v0.11.1/matterbase-macos-amd64"
    sha256 "94835295eae90108f548fa88dbf588d7d526449e67063d62b71945df6b16cb75"
  end
  version "0.11.1"
  license "MIT"

  depends_on :macos
  depends_on "rhsev/tap/grubber"

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "matterbase-macos-#{arch}" => "matterbase"
    chmod 0755, bin/"matterbase"
  end

  def caveats
    <<~EOS
      Optional helpers:
        brew install duckdb   # SQL WHERE clauses and the filename search
        brew install bat      # highlighted preview of text files
      apex renders the Markdown preview: https://github.com/ttscoff/apex
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/matterbase --version")
  end
end
