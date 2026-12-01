class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.1.3/alter-mcp-macos-arm64.tar.gz"
      sha256 "a9a85f284ea3faca9a0a387402eddde4436a3a7abb241e1772bc612814185b00"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.1.3/alter-mcp-macos-x64.tar.gz"
      sha256 "e62d5ba4bcdb1dc7ea18717501d9d600f501c8abca81f05394dd39ad5428d06a"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
