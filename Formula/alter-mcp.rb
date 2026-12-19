class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.2/alter-mcp-macos-arm64.tar.gz"
      sha256 "b7b78172b962c363c0c7176317e3704481e676a2cf40278ee65dbfeb3fa9b467"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.2/alter-mcp-macos-x64.tar.gz"
      sha256 "d82322a7d628c03451f022eacb539e68645118da12be561098b21320a01a4dfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.2/alter-mcp-linux-arm64.tar.gz"
      sha256 "0eba05c3cc30e7c20de03bddbeda23c93fbcc3a3dfdceeacd64cddb60edf60ef"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.2/alter-mcp-linux-x64.tar.gz"
      sha256 "7e40b5decf1f56ec9f2577176ca23c5dbc1b06d871878655ba3228f478cf1ce9"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
