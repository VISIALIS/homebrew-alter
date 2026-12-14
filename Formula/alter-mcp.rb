class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "5c5afc50be39aed4776709638a233493b5155ceb5b561f8b6c858eded6970f96"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.0/alter-mcp-macos-x64.tar.gz"
      sha256 "89a5189769307fd08eaf99478e24ae4653b00a8f7e0a38d95d4bbf689679ebc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "714f9ddb76c3a79b87d44189c5d6ee5f4bf59c2d5b7d8bdb2b076421bb2c78bb"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.14.0/alter-mcp-linux-x64.tar.gz"
      sha256 "d49da8ef670f8dbdfc5343714a12a9ff2b0f5ee587a0498bbeb242655920f568"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
