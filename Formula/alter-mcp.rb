class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "828383bc5374c79885a02be800210984867eb3268215753d42b0ba78334f7a83"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.1/alter-mcp-macos-x64.tar.gz"
      sha256 "334b5eef1e75491a32209e9d9a5f7a34a8ec0a3c6cf9e61a789c0986b12881c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "2b0fed371a025ed483ddfd62c6aa167d5206c568033a0dfa7c08a0ca8fef2f24"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.1/alter-mcp-linux-x64.tar.gz"
      sha256 "84e544f039ce3a9e1527797b8ab9bb6bfb516c746ea511a97b95f99013de0316"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
