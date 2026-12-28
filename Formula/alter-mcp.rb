class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.28.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "7725c190bfef98616f4c0d404457f0d7a6be28b796195a844ba67b61f73c176c"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.28.0/alter-mcp-macos-x64.tar.gz"
      sha256 "53479598741d9c0b78ab6119586be66d18cffc4ac4ce4c3b01ca35af17a0adfb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.28.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "edea5eecde13d2a17abcd195e656c5fa7ab918bc5dfaecb7d417dc45b7fb230a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.28.0/alter-mcp-linux-x64.tar.gz"
      sha256 "825bebc60ca5d3a1f2ee027fbdc098c5fcac80f8156b9917655a1914b8c5f425"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
