class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.29.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "d9283aec7dd84203a5ff94e85bfa4e9b11831b177a1882234941bcc23338ef69"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.29.0/alter-mcp-macos-x64.tar.gz"
      sha256 "a7e3e0e93a3b8005547ecf1070447ec7744d76ffb8b1500ac56a91cf4609dee6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.29.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "dcc31e4ee83cab7ad1559913740a2976cfd68af45aa538bddbdd19d799f1cd78"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.29.0/alter-mcp-linux-x64.tar.gz"
      sha256 "8b5dee7d605da9908f88bdc89cca4c83ffb9c7661e21232cf0bf94a2044ef87f"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
