class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "6b288c484ee1088c8f2eafdfc5a2ea3de080d29a73f1051541c0b040ac50c46b"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.0/alter-mcp-macos-x64.tar.gz"
      sha256 "587a428a570226a0fee0252eab4d2319759c4b8ffda3baf735c7d33228f2b3b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "1bb93663ede277cec47213551d2166ac8bc906ef5a41ebc21b4287f63e9b8692"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.0/alter-mcp-linux-x64.tar.gz"
      sha256 "3c6540f18a442d46af3725259e5ce5f52b8acba5630bd15e1832a22bc186a0a6"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
