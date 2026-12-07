class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "7d8981cf5e8403cec154dfce1861518f1cc9f752da03147e39df4c80bebca75c"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.0/alter-mcp-macos-x64.tar.gz"
      sha256 "e9132a565bf5b82d2003316743f4fe6657fbebca4b52620e3f171ba97ad97455"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "33b8a202471802e85b875e4ac68f45cbac868ad897dbf40e5ca12a8a5dad3744"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.0/alter-mcp-linux-x64.tar.gz"
      sha256 "f0af3c2da6d6421595e2fe76e696037578409026e3b2400f71388f88b37cc4fd"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
