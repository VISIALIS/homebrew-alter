class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.2/alter-mcp-macos-arm64.tar.gz"
      sha256 "5dedb5f022003f2671a2ec18d0c46cd88be3f5e014405253b1dfd8044bf11072"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.2/alter-mcp-macos-x64.tar.gz"
      sha256 "bd96d604e16072cadc2375afe8caafa56bd0f17b3a67521a34a189e2d561cf6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.2/alter-mcp-linux-arm64.tar.gz"
      sha256 "f8146ce92905dd2f85a9d8b2f8dcf424e13fa99cf138976c132fc31ff1f7b3d9"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.2/alter-mcp-linux-x64.tar.gz"
      sha256 "90a8f8342273a13468b51019dd158bb186368f12d9bcf2318647255971a34832"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
