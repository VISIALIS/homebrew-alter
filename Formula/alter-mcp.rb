class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "4cb1eef1cae58a231e98d6222c557fd5701e0c40502a6f840c0ccdbf3b46cc23"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-macos-x64.tar.gz"
      sha256 "71957f72ce3b19f5d388ceae738c4a8a5c4bea38cc29dd53d5d331ad3a1982d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "1f1b618a6968263e3b350cfac216d14dbd9df38c11a99fb9d276538d940292df"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-linux-x64.tar.gz"
      sha256 "ec1dda1660b38a9798d9f91b1a4b6a2dec163198bdcab6d7a06ca91d5ca70c2c"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
