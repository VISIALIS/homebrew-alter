class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "35d2ec4cbee120f818d1cbcb6d124d8bb5e484a2fd6196d71a229befbefceeb0"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.1/alter-mcp-macos-x64.tar.gz"
      sha256 "3558ceb303a4df73799ef72ac0049b77c624ba35cde13837b941f0cd4884f752"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "ffb0fb3ea6d19bc62f8f7b35c487f6f5ddf8d3666c17adf6ba8c3d69d02c7b7b"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.1/alter-mcp-linux-x64.tar.gz"
      sha256 "b9669f4c0435b7c0a6843c7319adc4235fd527c86ad8d3280e6d4e5575bda2c6"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
