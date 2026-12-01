class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.1.2/alter-mcp-macos-arm64.tar.gz"
      sha256 "794f1b7dad7a889d8eb4e739b182e1c6d1e1cf854fc8b07a7b4a2993bd8c1c92"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.1.2/alter-mcp-macos-x64.tar.gz"
      sha256 "aef5f3aa2a03dd7b757922604bebae50ce341f003d3f8abe777f0652e7dc6b3c"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
