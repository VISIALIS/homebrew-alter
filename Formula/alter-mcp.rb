class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.6/alter-mcp-macos-arm64.tar.gz"
      sha256 "7b3c886d4d6c7ebe9aedd93447855e50b43e355b02dce58b0147e00e0b8df619"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.6/alter-mcp-macos-x64.tar.gz"
      sha256 "aa12d2ea3c65688d82fd7cb49190829b48f8b4e040c0cbf7d232944868ffef1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.6/alter-mcp-linux-arm64.tar.gz"
      sha256 "74bbd20d026477f77093e5a8408fc136e5e70e033d328a32af4dd87601f3d9a3"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.6/alter-mcp-linux-x64.tar.gz"
      sha256 "a6379731f07b465ecbab8bda3d888e53788b21969fb261ba31b3564954b6ea35"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
