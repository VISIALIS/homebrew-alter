class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.15.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "591b0a17a66c0ed4ba165e3fc21df3f578933db453de3375ef9a2f7917aed5c8"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.15.0/alter-mcp-macos-x64.tar.gz"
      sha256 "4708ddf03eca9398536db9768b184e9c88acffe5fa0c32450374ebe0420bf226"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.15.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "e65b0ec6c98c07d7754e8ef1364ddab7ee0ec297b7694aa13264d3da2853ed96"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.15.0/alter-mcp-linux-x64.tar.gz"
      sha256 "0b42d484b164e983ddf9a90cb4ffb70d65774ef5c86d935ee9b181bec5cd64ad"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
