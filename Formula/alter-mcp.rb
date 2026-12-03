class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.2/alter-mcp-macos-arm64.tar.gz"
      sha256 "b0714eb8ca844ceed7fbddff6c95eb934a3f75564031fa5203f2b23672a5c837"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.2/alter-mcp-macos-x64.tar.gz"
      sha256 "a5e5defe2e74820c1f9240eb2fc57bc52ee05b364475cc088381b8feadab6ab4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.2/alter-mcp-linux-arm64.tar.gz"
      sha256 "a8407103f0d5516e93f55a1dae5cb3a2efe1a972ed3ceb09666043c38e8288f3"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.2/alter-mcp-linux-x64.tar.gz"
      sha256 "9f53e70d720765121f109662a1d9fdb0020a9e8a1bf15cba6bd31484326224d9"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
