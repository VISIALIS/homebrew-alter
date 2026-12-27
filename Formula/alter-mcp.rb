class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.26.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "f1749d6722d3cf2433480c24c3636457c7250d0c08ed09af1523ca802b55c9af"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.26.0/alter-mcp-macos-x64.tar.gz"
      sha256 "113fc9774c296d1031a739af277caf0df548723fff7007338791290598755430"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.26.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "d5e4f6af4e072eb0c178f406c6ba0ed71dd8fe079739042da3839552db1d9572"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.26.0/alter-mcp-linux-x64.tar.gz"
      sha256 "a5ddcac7e0978399162b8492f2b70a06174f87d6db7e22be10c0eb0a6fc0ac6f"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
