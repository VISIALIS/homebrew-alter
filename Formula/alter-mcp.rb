class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.30.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "0c0c9f830e00ae93ec213825964b76e8a5120ae0320f42e337b423cfd84f7295"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.30.0/alter-mcp-macos-x64.tar.gz"
      sha256 "8ce3057ca8f48c802886030d6056863a9551d66296b2ba5607c1bf52f53f1c57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.30.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "6eb55eb98e854bdf79870c749d26e266ddd26246aa92df739eabc5843b0bad9a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.30.0/alter-mcp-linux-x64.tar.gz"
      sha256 "9a45965e707f1a3e86145907f53f77e4a8f9b4bbaf3035660b3840363489c85f"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
