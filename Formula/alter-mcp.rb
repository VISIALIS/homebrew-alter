class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.4/alter-mcp-macos-arm64.tar.gz"
      sha256 "423daf5df34362705a84a741fc626f45f0b20bcf423af7af8c176028f0ca9dee"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.4/alter-mcp-macos-x64.tar.gz"
      sha256 "d7e7488310c9ff1d160b236fd8383c81d7be1c5bf091104bfbc5d46d3dce7c62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.4/alter-mcp-linux-arm64.tar.gz"
      sha256 "f60bf4dd21eaed9d3f95b73295cc956d7060130f02ca74cb7631a461e24dc5b9"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.24.4/alter-mcp-linux-x64.tar.gz"
      sha256 "6fcef31f2a2b5c7c19fa3a1dbfd2723f74d7548fd30c8f99dc8ee21546cf3c0c"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
