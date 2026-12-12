class Matterbase < Formula
  desc "Table view on frontmatter and YAML records in Markdown notes"
  homepage "https://github.com/rhsev/matterbase"
  url "https://github.com/rhsev/matterbase/archive/refs/tags/v0.10.1.tar.gz"
  sha256 "fe1b5fb9c2bc7d54722602b385595e76e9efc04b896a62668c3d8f76af4b3c9f"
  license "MIT"
  head "https://github.com/rhsev/matterbase.git", branch: "main"

  depends_on "go" => :build
  depends_on "rhsev/tap/grubber"

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/matterbase"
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
