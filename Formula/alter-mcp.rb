class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "6d0f610f6df59fad10c74ab5b29092e793aef6ad9a29a8ad7d3fdffc67966593"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.1/alter-mcp-macos-x64.tar.gz"
      sha256 "3a40831f45ea790e6d0197d34aa4e75b9aecb109275c2599461f69cfc6fcbfb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "3ad4590c8444aaacc9fec0d5aa8585ef1f0137a2a260f071203ff478bc15d6c6"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.6.1/alter-mcp-linux-x64.tar.gz"
      sha256 "59829b6098c0363e581dbed6c1974f4a6eab8ef1811426e54ca17bae6ea1d0d5"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
