class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "07ab2a6538d0f4e3eca83d63f1830a997560950b6d4ddb0a67239b74e4b13f53"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.0/alter-mcp-macos-x64.tar.gz"
      sha256 "4e0d8ce1dc1cbadb9eddcc94fe42b7c06c4206cb8b4cb547cdcaa83684f6cfc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "328c0c20c40312d677e65a8d1d9bf05c030b2709a430cc3bfdea77914876b380"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.0/alter-mcp-linux-x64.tar.gz"
      sha256 "bd9281b00909c805fffe9c3b7d9d225fcabfac1249360dea611487dc06d0da58"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
