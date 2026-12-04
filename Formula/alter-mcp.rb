class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.2/alter-mcp-macos-arm64.tar.gz"
      sha256 "15188058c246920e0bbd304700465120af286599570b22dad88c7af586e8c1ff"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.2/alter-mcp-macos-x64.tar.gz"
      sha256 "1980c98f51b3ab3c92b3633da1264374ab43639531a5c390c8e7ec45ad7bac4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.2/alter-mcp-linux-arm64.tar.gz"
      sha256 "7fb28082821911b7a5da6f080fe3ca7b66a2ce8a5ba6e8cff3d30f6b3810e3da"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.2/alter-mcp-linux-x64.tar.gz"
      sha256 "025e3982fd827ddb585509b757ddbef0177f6842e4da7a36cb688092738d416b"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
