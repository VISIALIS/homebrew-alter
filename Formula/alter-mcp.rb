class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.1.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "d1f1a1fca7725ca7634bf99694e22d2a4b9499beae59687e2048f6966c6f08fd"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.1.1/alter-mcp-macos-x64.tar.gz"
      sha256 "5abde25a86430988ee5d6b054d7cdaf26b1b50c034b2a486410fda258985a8ec"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
