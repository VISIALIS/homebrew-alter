class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.4/alter-mcp-macos-arm64.tar.gz"
      sha256 "cfb37329ba9a6c882fe6d45d443ffb370316d36476259835541c421622f9d6ed"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.4/alter-mcp-macos-x64.tar.gz"
      sha256 "79f852f3574302103fa8eb7dc053e4fe7749c887cc0be6fe5c45b760714dd126"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.4/alter-mcp-linux-arm64.tar.gz"
      sha256 "79d2054f5cd5aba91b00fd3edf990b1309370735568b67ab41413c32236ca5ee"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.4/alter-mcp-linux-x64.tar.gz"
      sha256 "9ced52d35e58ee815757bc8e745f3e167293ced544d3fe3152d867b730b4c6ad"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
