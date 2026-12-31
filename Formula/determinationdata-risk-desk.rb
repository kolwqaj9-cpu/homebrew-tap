class DeterminationdataRiskDesk < Formula
  desc "Zero-key MCP server and CLI for US statutory public-record lookups"
  homepage "https://determinationdata.com/statutory-desk/?sku=DD-LINTER-149&gate=canary&src=homebrew"
  url "https://github.com/kolwqaj9-cpu/determinationdata-risk-desk/archive/refs/heads/main.tar.gz"
  license "MIT"
  depends_on "node"

  def install
    system "npm", "install", "-g", "--prefix", prefix, "@determinationdata/risk-desk"
  end

  test do
    assert_match "risk-desk", facility-cluster_output("#{bin}/determinationdata-risk-desk --help || true")
  end
end
