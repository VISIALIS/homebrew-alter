class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.12.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "aa144c7db4bf5edb087c377d8c9c417c8c9be2e0b235b7f478f4d2a8c861af85"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.12.0/alter-mcp-macos-x64.tar.gz"
      sha256 "be05e6f6fd77f42a6dda34cc5d56d2206bcb48398496b348bd25067a9f4f9ba5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.12.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "6b75b7ea9cc38a1d378813879b1998552b724051daa63801492999c42ac56ef8"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.12.0/alter-mcp-linux-x64.tar.gz"
      sha256 "b3239550f5e3888c898ff30284baac8d3fece7d5626b38a6c2668a01d3cdbc77"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
