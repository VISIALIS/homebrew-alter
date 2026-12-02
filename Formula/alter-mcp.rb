class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "c8bc75d271ff4b311fd33f085e2171c15b06f02f28a102fdd9ad7ac6069257a8"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-macos-x64.tar.gz"
      sha256 "6a92365c3754d8855f0016251da3c37250928dc134bbb4ed3adf6f3629f46359"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "e959970946515e8eda3a5732ae1f5d13c4d315fed4e522132d3e1ff42dd1ff07"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-linux-x64.tar.gz"
      sha256 "ed090fbc4eedb4fa9a20faa1f1bcb9dcf76b66b6601240cd4a13f8918d2600e9"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
