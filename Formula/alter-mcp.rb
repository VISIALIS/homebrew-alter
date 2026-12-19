class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.25.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "d53dd91f533a77e71114e35109a1669412fa6956d3d84b0d0ee791552eab4340"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.25.0/alter-mcp-macos-x64.tar.gz"
      sha256 "39923f4bc9e8ee917ff2343b96d7e71efbe111770cf485752fa17ce7949cfe33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.25.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "4b1b4a4037ec1a68d7be4e2259a1a548e7a9e5cf51c9b4ddc80ab16555ee6490"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.25.0/alter-mcp-linux-x64.tar.gz"
      sha256 "d5b2db38aaa57ec4ecc29048f7493d46c4a6f9ec08ec8c39d3dacfb689a9fb91"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
