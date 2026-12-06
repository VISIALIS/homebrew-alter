class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.9.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "730d98fe57aac17f1a0ebba84b8a8ca02f7449b3603a4180a4176a4dd864661c"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.9.0/alter-mcp-macos-x64.tar.gz"
      sha256 "b50d937b80d501d13c9dbbc38123f1dae38d8add4582d4f1ea397ae315bcd943"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.9.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "db6deaa5c4c906f7e9a1187840dca9cbe4eaac6ffee2ceaf805bd0a105a9b8b9"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.9.0/alter-mcp-linux-x64.tar.gz"
      sha256 "8f5155e0aae68ae60b23fbeb532fd4ec0611c3ea25c400def93766b7ac4a3ef4"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
