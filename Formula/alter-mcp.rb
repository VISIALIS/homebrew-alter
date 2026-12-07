class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.10.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "5bbe3eb611c684cf4853b83769d82f0f7bb06207bb606e99456e8bcae8769517"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.10.0/alter-mcp-macos-x64.tar.gz"
      sha256 "81546ba36255b0031fd753e9f0a6a5cac49ad0e4a0076f815f02a680c639fc0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.10.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "3442d7e368325c2b66f1d78a2aef5616cff080ef8c34c96056f09c1391cbe2c3"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.10.0/alter-mcp-linux-x64.tar.gz"
      sha256 "72762fd63e2c76e6d1e28588001170826e6697e83c787d18f3a51c6709edad81"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
