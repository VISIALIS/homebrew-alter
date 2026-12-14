class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.6/alter-mcp-macos-arm64.tar.gz"
      sha256 "3734230983e570d216590288e5a22ff86d160955cd4cacd07400fa1213c9d8bf"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.6/alter-mcp-macos-x64.tar.gz"
      sha256 "7521a4214f9e8d313ea1dfea3a4e9cec32de0739bb7fddd0726bf51d31c87315"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.6/alter-mcp-linux-arm64.tar.gz"
      sha256 "e48ac601e21cda265d8088b8810fd528d91716cabca8bdad8c1ef186ea34854f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.6/alter-mcp-linux-x64.tar.gz"
      sha256 "41fd78eabcab4916ffce72f3cfecef723e8631910d91fdcdc01180cad5acb77c"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
