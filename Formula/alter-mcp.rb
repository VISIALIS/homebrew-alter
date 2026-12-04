class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.5/alter-mcp-macos-arm64.tar.gz"
      sha256 "950dbd36c0aec5c927d388139021f6259123a6898f4471fec0e32d9d53968d5f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.5/alter-mcp-macos-x64.tar.gz"
      sha256 "17bcd44678756461ea9412f3732701520e9aeb2f19f36f8771cf0d231de5a63d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.5/alter-mcp-linux-arm64.tar.gz"
      sha256 "22b4baf6ef9e16aca8fe0b2bc16143ca15264d17e17e42322c49d024a324795c"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.5/alter-mcp-linux-x64.tar.gz"
      sha256 "337fc9fcb9f34c549fa8f3581cf4d9e715073ff608b28aa5ac4e84e9bdcf1b65"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
