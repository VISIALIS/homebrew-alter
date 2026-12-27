class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.27.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "26ab4a5e346aee5162e1c742bd746a4df99d2da8a16a19501c2207ce944078d6"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.27.0/alter-mcp-macos-x64.tar.gz"
      sha256 "8d536dfd4264ffeca09b21d95feb7cb7a8134bbf76e7fed3f0e9e1f7ae1996ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.27.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "dbb13f41d9eee20484af9669b697062391e2fbc40e0c8de796d6a45742a24a7a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.27.0/alter-mcp-linux-x64.tar.gz"
      sha256 "9979029fa9f522e60dc767444cb90da1c7103deac708be9671dadbd7f818cbef"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
