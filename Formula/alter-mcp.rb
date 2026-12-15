class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "058f4f897df674ed96905f68ca30ed387c2224947e8dc9a208751d46b6b51151"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.0/alter-mcp-macos-x64.tar.gz"
      sha256 "b1c2c72f182d05033343fa821680db982d006b76508c96b9e273d600898084c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "e76c26578ec1941c169d59f8c82d330e08f90556405aeec745f1b47a0b890326"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.0/alter-mcp-linux-x64.tar.gz"
      sha256 "ecd1c77e1de9584dc80ce9fb343e84d6d7434dd86b206067dd0a494fda950654"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
