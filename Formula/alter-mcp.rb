class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.11/alter-mcp-macos-arm64.tar.gz"
      sha256 "115f51f11275ffcf809628ff45ba92e4f0cc4b22587642c03b5283f318470ac8"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.11/alter-mcp-macos-x64.tar.gz"
      sha256 "ba25e7b46af762ebcbd6a033ff3a4057c5f28ba6a056185b67764ed84a76273b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.11/alter-mcp-linux-arm64.tar.gz"
      sha256 "168543ad998ef342804bab0e8ecce9d5c2cdf7760d430abc690374c22c38b15f"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.11/alter-mcp-linux-x64.tar.gz"
      sha256 "978155cdc2d228efc65f0a875b34b0d490878473606dc258902d07a260efbfe2"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
