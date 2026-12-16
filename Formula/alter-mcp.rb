class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "9b76b3cc117f45678732c9e2f661203017b9b860e6e7ad18b86181cb351170a0"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.0/alter-mcp-macos-x64.tar.gz"
      sha256 "2a7726b5be647df6f45169c9fb3d41dac68feb03e79d05ff5d419e6f5aef07bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "66d6998e90697d1d390ad67c7958fe120ff14b7f2ccbefb08eaea8fc671df490"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.0/alter-mcp-linux-x64.tar.gz"
      sha256 "afb40d4e9d1805e16f3d4ed192134eb78b11e7f999c7b117e3d8f7310b64de98"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
