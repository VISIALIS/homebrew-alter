class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.5/alter-mcp-macos-arm64.tar.gz"
      sha256 "d235abb7a9bea79bc1d78b3e4ce38e5ef1434a7ce95828f9d6f461690fabe2ac"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.5/alter-mcp-macos-x64.tar.gz"
      sha256 "368533e20f1265c71b11b91babd3e20f5a44a232fef27d1d2563bd4610681493"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.5/alter-mcp-linux-arm64.tar.gz"
      sha256 "c8f5b510dbda63d332660923a9550529058beb78d3137572720b8955bc6fd826"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.5/alter-mcp-linux-x64.tar.gz"
      sha256 "7f591bcda417ad16ebb9ab81c4b5f20d32ce606bbfea0227d6aa6e1a0954d347"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
