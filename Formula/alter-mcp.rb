class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.5/alter-mcp-macos-arm64.tar.gz"
      sha256 "04fb30a9ce4fd457580a3fdb151a1a8fc29aa83edb3042ec7343c79b2ed60159"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.5/alter-mcp-macos-x64.tar.gz"
      sha256 "ea70bd94a2c66d776a99d1ae346b4a92c6574425f9dabc150b5a2cbcee49b7fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.5/alter-mcp-linux-arm64.tar.gz"
      sha256 "43b782da1e34efbc7bad7e757869535338cebcfb02593f52de21fc14770aa449"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.5/alter-mcp-linux-x64.tar.gz"
      sha256 "3d4211009e5994120fcc90d5f364a696f76a8095b554378888c87deac0405b96"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
