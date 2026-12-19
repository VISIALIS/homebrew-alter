class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.3/alter-mcp-macos-arm64.tar.gz"
      sha256 "c0b9efa97c7f75e79e3f4d3db34ec45ad100decac8d2a8cdd89fb94a75d13e0e"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.3/alter-mcp-macos-x64.tar.gz"
      sha256 "d497bc981c1ba1d5b6bd1abea61e3b27f28985a25418759ad6f7e374ab731b06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.3/alter-mcp-linux-arm64.tar.gz"
      sha256 "fb7090584ae96ed5bc8acd74a927e23d293d489d061b44aaf6ac4232f965cddb"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.3/alter-mcp-linux-x64.tar.gz"
      sha256 "86f637427519b0140326968d1c4d8e74144f6774a34caf71d040097574e73336"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
