class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.2/alter-mcp-macos-arm64.tar.gz"
      sha256 "4173c22ecd05495d8b1e627fa103657b3cc544127da5cf8c9caea7ad252b71b0"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.2/alter-mcp-macos-x64.tar.gz"
      sha256 "15d4931afef7e44a9a8e96db28db39907b6274ba867da8cd62f4e9dd0ec45c4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.2/alter-mcp-linux-arm64.tar.gz"
      sha256 "aa6ada687bdca6e01d801edefc279993bd63a8f5ad72468c087748dbf5fe6b90"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.2/alter-mcp-linux-x64.tar.gz"
      sha256 "4d294be03368d690b46035e3d5152d7eee8f52e5f91f4a51c1252edb0707aaf7"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
