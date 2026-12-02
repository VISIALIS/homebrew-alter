class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "95279ea821d0a459228d4be6907670ada3131c32e57c0a4c6c2162368b2cdab5"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-macos-x64.tar.gz"
      sha256 "558974c93e0b20ea7bc0576e2fc5004e035c135debc4c8f065e7bb39eec492f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "db7d33d721e47c82d099efba6cd27baccf9d19c0c2e2cecda973667f7fb07d54"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-linux-x64.tar.gz"
      sha256 "bdc83fe4b5c9cd55b028f972bf22123c45ffa276bf3064d68b436b37c53d2007"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
