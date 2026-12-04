class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.3/alter-mcp-macos-arm64.tar.gz"
      sha256 "344b927a776cee06640e20ca6fcbf93412894d276626ed80eecece0988c05313"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.3/alter-mcp-macos-x64.tar.gz"
      sha256 "71833d4f2d65135030939d0a5d69d752e8020ed100160cfd59610acee3e9b67b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.3/alter-mcp-linux-arm64.tar.gz"
      sha256 "2a28b210ab39ae4479b00b3badcc07a8a1216a87f80e45247aab640fb19f5e83"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.3/alter-mcp-linux-x64.tar.gz"
      sha256 "9bdde4fb77be222662dce1e766cca3ef7217ed06d92d4a6fb8de1e65e270480e"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
