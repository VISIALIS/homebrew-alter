class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "786c52c0112f5975390eb15433eb280fa75fe384ba1e69a92db29adb5dd6e919"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.1/alter-mcp-macos-x64.tar.gz"
      sha256 "b6249079ee4ee8d2f5d2dd0f50c9973f9b250ee90c6e8020d8dea56eb9eb1e11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "fb47347ea24b1d51ce649e3730b3e2806025f5067543fdfce1ec41b9f7bbf3b2"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.1/alter-mcp-linux-x64.tar.gz"
      sha256 "db9f00a93bae00f53b48445ed55af5087682f3f851ddd9ec4d1544dc1b104fcd"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
