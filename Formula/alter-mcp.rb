class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "af1871cc7058b3f163d79c617cae744bcfe2abf6350617af7bf829c29d353b67"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.0/alter-mcp-macos-x64.tar.gz"
      sha256 "3a1feb61007558e541f6350177adaf54d85202d452a41d0e453c6a74531b2deb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "a388657c4a50b4563f44e719706c89b72acb71ea1b80a9d0870ed958cc8bed26"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.0/alter-mcp-linux-x64.tar.gz"
      sha256 "c6e636da9bc6a3969d1707a819fc8757eb7240e25e26db3c242a5e108e882bf6"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
