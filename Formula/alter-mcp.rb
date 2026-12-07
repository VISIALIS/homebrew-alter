class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "345237545da51d8f3f43a078decf38d4a2603cbfdf63cdba747cf58352b9a6db"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.1/alter-mcp-macos-x64.tar.gz"
      sha256 "2bdbc99ff3ea37b714fb29cf6eafc12b69f0b2ab06a50a8ef8f0f3986f5b0e9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "b6684cd845fe8f08113e933de713f4e3f4f8fafbd2ad14ffec48bd7b6a198011"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.11.1/alter-mcp-linux-x64.tar.gz"
      sha256 "3022bc8f46f6274f46bd03e0e6a336c9d1ab583fba3ee64d7975b285aefb03a0"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
