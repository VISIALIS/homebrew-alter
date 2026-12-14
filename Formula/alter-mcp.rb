class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "05b190d5ca75bc4e718551fdc27d8ab7fc52d4d46c40c18f2c3ba9bae8e0a5dc"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.0/alter-mcp-macos-x64.tar.gz"
      sha256 "2315a71ef9ef644ff2e23e2350e503db403f2e6ac491f59fddb4bec0de7c2e8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "db84dedd04c6a1c87be0558e06e1c24a88329c4e60a38d41f267670467fbf243"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.0/alter-mcp-linux-x64.tar.gz"
      sha256 "c29b80c21cd7a30f85a2a46ac26f4779f063c24eba4ea2f0f31d7a3645c94961"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
