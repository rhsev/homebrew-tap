class Matterbase < Formula
  desc "Table view on frontmatter and YAML records in Markdown notes"
  homepage "https://github.com/rhsev/matterbase"
  if Hardware::CPU.arm?
    url "https://github.com/rhsev/matterbase/releases/download/v0.11.0/matterbase-macos-arm64"
    sha256 "5fa0e7564b9eb0f09d2ee7c848f420d8765070c975800f06bf97a6e3c59ed828"
  else
    url "https://github.com/rhsev/matterbase/releases/download/v0.11.0/matterbase-macos-amd64"
    sha256 "f143acf6c5de664e75b9b15d2624c79c4f84d7a44b00d05498ba6bac828def03"
  end
  version "0.11.0"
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
