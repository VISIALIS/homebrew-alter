class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.2/alter-mcp-macos-arm64.tar.gz"
      sha256 "65edb309948a6ff0bcbccbcb09ea20817387f69b7dffc7a45f42851b37b4793b"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.2/alter-mcp-macos-x64.tar.gz"
      sha256 "f2c23a28aa12b1192215d9d4a3c6f93158d041306cab05e59ecfe86897aaea21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.2/alter-mcp-linux-arm64.tar.gz"
      sha256 "3eaf57e6494f18477d6e1685e543f8324a26f982a992a73f385cbbc539cfc8ce"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.2/alter-mcp-linux-x64.tar.gz"
      sha256 "731d7a22f2dbff9226f1c9afe37f8416fb89e1ce2ad5bad58226f5276af9e8bc"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
