class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.3/alter-mcp-macos-arm64.tar.gz"
      sha256 "5a9cfc164ca1cbb6f1415a8603509ca2e6dd45a7453a3ccd0609a329f8572622"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.3/alter-mcp-macos-x64.tar.gz"
      sha256 "1b3c1a0950def4514a31d88b43b46138d63c0893721ecb4318830595b3654418"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.3/alter-mcp-linux-arm64.tar.gz"
      sha256 "246722c10f3a3f480b5608756040d19f9d1a5401c60e17853e4755b3b29d74a5"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.3/alter-mcp-linux-x64.tar.gz"
      sha256 "78ec8a5a94f939a01f1182e3bacc6cefb589d4d8b10b8e5e5ef8ad645e8f61da"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
