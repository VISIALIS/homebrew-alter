class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "45dd34a332bb613e0999aad3bf0fab4f8815a22a7955ecfd303845e3e364cd64"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.1/alter-mcp-macos-x64.tar.gz"
      sha256 "52d377c615fa5a374e4e0fa19991eecf3ae2821c836d882ee5cc235253d9ebc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "9b713e7f0776baf340d797eb7fbd4b471c94c8bb7b5985a255d3635ae7f37b11"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.18.1/alter-mcp-linux-x64.tar.gz"
      sha256 "22e1ba6b572763b5a55461e8742eba9b8ef03100aca6ac05885087d5243216a0"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
