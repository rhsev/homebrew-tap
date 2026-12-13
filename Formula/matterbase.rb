class Matterbase < Formula
  desc "Table view on frontmatter and YAML records in Markdown notes"
  homepage "https://github.com/rhsev/matterbase"
  if Hardware::CPU.arm?
    url "https://github.com/rhsev/matterbase/releases/download/v0.10.1/matterbase-macos-arm64"
    sha256 "9f6e46df84c0ff2ad4cf0772901849679e3805b87d90c14394bba35e2b5e8d7e"
  else
    url "https://github.com/rhsev/matterbase/releases/download/v0.10.1/matterbase-macos-amd64"
    sha256 "c2bb857186e06e665919be8a8309a1dde26d9f220521d38f01dc9b8863b130cf"
  end
  version "0.10.1"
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
