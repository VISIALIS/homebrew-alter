class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.3/alter-mcp-macos-arm64.tar.gz"
      sha256 "9c7325b662dc6518bf297bf00543de10676aed73aaafc1456ef27204080caf6a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.3/alter-mcp-macos-x64.tar.gz"
      sha256 "b45ba10b6b8f7b7ac49301ff958f266448d4992bc3d0313ffd2102517b2cecde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.3/alter-mcp-linux-arm64.tar.gz"
      sha256 "29dcb23427d7e8b340995677a9a2dfb3446825c7e57222ba4c79192924feb13b"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.3/alter-mcp-linux-x64.tar.gz"
      sha256 "9882a210e28cc410b00ae9fbe4ee666a032cf483ec77715ae7d19e97b35bcb19"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
