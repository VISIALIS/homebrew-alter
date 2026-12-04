class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.8/alter-mcp-macos-arm64.tar.gz"
      sha256 "4ec97acecaf9aedc4f695a4df7d90a319733855ee05199980dfc72bae47dadcd"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.8/alter-mcp-macos-x64.tar.gz"
      sha256 "03e53b278ce8489f06119c7efd9fd3e0b2b44192615fa5ba1e2cca806c1dc3a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.8/alter-mcp-linux-arm64.tar.gz"
      sha256 "8c91ccac6864819dc1178301833ab0cbcb8280055e9f2d6e48d171709a54d42f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.8/alter-mcp-linux-x64.tar.gz"
      sha256 "1cafb30bbf797ab41242cb01486ec0bbe17889bd9469e2cd0c2ee0ec6fe4f6f7"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
