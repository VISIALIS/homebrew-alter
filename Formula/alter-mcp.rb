class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.12/alter-mcp-macos-arm64.tar.gz"
      sha256 "b84a045bb10d7cdfe1bec50bd6b305e10212f7a482a7744f61237a083646d877"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.12/alter-mcp-macos-x64.tar.gz"
      sha256 "f0ad6a495f0a8c011df306825d775553bb93ade8035d58ddf7730e05bfce96ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.12/alter-mcp-linux-arm64.tar.gz"
      sha256 "acc4d5e2e35fb88dc36a5bc97d94b52c4175c4e37487dc284cd30a1cc7458a38"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.12/alter-mcp-linux-x64.tar.gz"
      sha256 "bdba93c06fcec5c95623fa07edd32667a96e3335f87496ac19d1ddd395e03ea9"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
