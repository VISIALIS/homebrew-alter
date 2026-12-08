class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "2055fdca523d76337b71e0c1c07408262e81feabd8aba8c740ad693794758a39"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.1/alter-mcp-macos-x64.tar.gz"
      sha256 "6b83ad7c23a7a039370728041ee08c5c02b35e374f3f40c1ab043cffc2429c9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "6eae200c20b1ac77f72c9b0c313cf882a77d70564e7620bf4dd4c21647d1e17d"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.1/alter-mcp-linux-x64.tar.gz"
      sha256 "262516ab9e2695d12c1d65a96e5c82c116140fbd04fd4a50fbbc72db3864e083"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
