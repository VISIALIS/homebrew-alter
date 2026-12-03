class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "013d533afc76a2868446d2e403d31922f5abad8bf49e909d5856776a0c42e05d"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.1/alter-mcp-macos-x64.tar.gz"
      sha256 "ac71d34df3fa668ce9d9a421d2bbe15ace5dae089e49433864a27103bbafe4d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "a30473a670e4d3ca151eb8472c5eadcf92b6abd1192485b8856acb57d8519c9f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.1/alter-mcp-linux-x64.tar.gz"
      sha256 "573caf6297aa6fe73afc2d56bde073dd3714d39cf24c4e8cc2167af0b1d6559f"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
