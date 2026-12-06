class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "19a218701cb8986a0094bbae4e15b5bf7493beca73d131b210fa5abe100e8681"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.0/alter-mcp-macos-x64.tar.gz"
      sha256 "99f81fd958ce6ddedb13121d80314441c292882bb46f00cf27f94260a8ce0b61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "dcff45c5262daf41424cab34125ae92fefebe3f6a8aeffb83e08337212bfb96e"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.0/alter-mcp-linux-x64.tar.gz"
      sha256 "7d1bf3c55a68e9f0656ec198b76bc6869b739ae5caf78ca34ece22cc4f564400"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
