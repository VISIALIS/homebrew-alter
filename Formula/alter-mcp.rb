class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.21.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "c98c0f3025f83284ffb87a227779c6e795709743f2c9bdca40e05773fa17319b"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.21.0/alter-mcp-macos-x64.tar.gz"
      sha256 "fbbc3d87c5e029e36e33b5d603683c620983439561c7f48596acf890f193bc9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.21.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "de501c2c142252bd086984617f1b13a9c836c67cf2c1b1c4b2fbc653bdfcb90a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.21.0/alter-mcp-linux-x64.tar.gz"
      sha256 "32b3d15cf5327e624adfb2999ea5ec738c3d3c153b8713758a6c8f041236f04b"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
