class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "b80656e6f7bdeb7e0ad0a6bc4e2cea17a47d979c3e4ac40ab3e79b1cc69f4976"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.1/alter-mcp-macos-x64.tar.gz"
      sha256 "9d6b1739537e109226d6ecbae842e1baef7aed862bed96e3736928ae640f156e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "47e0b69cb19d386300c628f40cb013a0d56523aa1570f36707109a46535af30f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.1/alter-mcp-linux-x64.tar.gz"
      sha256 "f4aa9f7a0f57e3cb6c5842905687429d228d0933318e9c9f24ecfc8aaa7ffc23"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
