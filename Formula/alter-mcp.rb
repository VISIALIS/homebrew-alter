class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.1.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "a760d25f81e7ce37988239f02674ab4763d16b0182a98db0d18e64329c5b3bcb"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.1.0/alter-mcp-macos-x64.tar.gz"
      sha256 "9c052814d22de150792c9ed6f5132bc1ca5ac0109ee17693f09f1addd2043917"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
