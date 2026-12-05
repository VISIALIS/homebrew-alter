class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.5.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "ce1eda4a165b43ccd523cf4dac5896f68ef7f730a77feb3a2082b2d6dfa46986"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.5.0/alter-mcp-macos-x64.tar.gz"
      sha256 "e9b30558d2318e0955bbb1632f25ce71f940ce2353a0092cb99f4c724cb3dcaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.5.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "fd588ceb765569b1d70b5c94767ebc35033d700cc6b82ebfc71eecbb7da4f8ea"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.5.0/alter-mcp-linux-x64.tar.gz"
      sha256 "ed0cd780644d1427f413ca3140e699b52d37e442500d571c03ca4650d2ee9ef0"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
