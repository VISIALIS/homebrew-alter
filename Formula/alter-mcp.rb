class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "517b7fe5ca15360256a9357501b8bcc372f6c04af52312c02d43a17b8089bcec"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.1/alter-mcp-macos-x64.tar.gz"
      sha256 "eba185ade597685c0a8c0175c00e5f31c3d53d5e31025cfe72dbb930dc8cc791"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "9ad7bd94ed3516c7c8f2f3fed9a4a924b30417d3dad550dd9815bf40fcb9a228"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.1/alter-mcp-linux-x64.tar.gz"
      sha256 "4a4f7de2c6de2a460366ea5cc29d88ba2e2b7f47a8525faceabd8436ff3e2cdf"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
