class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.4/alter-mcp-macos-arm64.tar.gz"
      sha256 "8ff5b6d575cb47b12f4c76980413f70fc44499dfacaa0a5b7a3dc0ec85fed1af"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.4/alter-mcp-macos-x64.tar.gz"
      sha256 "e0c4c02cae638f149b01308e76a4bcfbf6f48a82811af9ac5d687bf910c132d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.4/alter-mcp-linux-arm64.tar.gz"
      sha256 "62b4c38c6d8855b609ab51ca6f0794f06f661aac1238c8dde5a381562e3e4289"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.4/alter-mcp-linux-x64.tar.gz"
      sha256 "00f221dd75941fbe3b8a10ff39dc14df2db87591d5a713240459b87de150d0d1"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
