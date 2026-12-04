class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.9/alter-mcp-macos-arm64.tar.gz"
      sha256 "a1f4e1d721fa518276e2c540d1900c07e8dbef93c12c32c574ca16bef72c493e"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.9/alter-mcp-macos-x64.tar.gz"
      sha256 "429eabb9ab2f3b61b29e7780a672a9762f63dbe1e03c89672ca8f1ee345bb210"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.9/alter-mcp-linux-arm64.tar.gz"
      sha256 "5bd8be39f29932aab8de336a6807d96b4b6d1c26d3772dc432dc98bebb97bfab"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.9/alter-mcp-linux-x64.tar.gz"
      sha256 "945b2d9fe9e08428be23750d30caa78394db3585dac8208109f78a6be94719d5"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
