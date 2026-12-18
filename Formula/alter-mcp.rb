class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "11f865a181174cad687c253ddce6ba975762fdba1625f94d9753bd649bdca129"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.0/alter-mcp-macos-x64.tar.gz"
      sha256 "a5070b1fc3376055b79eea8daf641eec511a067d19219ec7995b3d3c7518e0ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "d25b042b869f4ca90ede4a58c4d973eb1195a10a451a9445ae3ac37c3adb6689"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.0/alter-mcp-linux-x64.tar.gz"
      sha256 "9a72224837113324c215e213e23223f5e1ebc109c960784e462a07e327bf47f8"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
