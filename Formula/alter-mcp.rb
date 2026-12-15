class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "00f96ea86c30f33054df3328a8a728917b1170821359a6dffc50cec8e9dbb4d3"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.0/alter-mcp-macos-x64.tar.gz"
      sha256 "3927b536a34008ff7935823272502ae431e337f8e09422361fd4d27349404551"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "1c92f87c258d91e8eafdf1bc2ec086d8f61dfeeed105c63271c394c7c64a304e"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.20.0/alter-mcp-linux-x64.tar.gz"
      sha256 "eca3382822b1438a0ad6643a72704332637f30a038f242f7ab66eaac1e34da92"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
