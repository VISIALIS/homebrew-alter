class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.2/alter-mcp-macos-arm64.tar.gz"
      sha256 "4e01f510a46caa5b52d0414a2695566608603a50a87b8906f9a0c90595a03960"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.2/alter-mcp-macos-x64.tar.gz"
      sha256 "bfb3b6d8fcf9a3e8a0011c748f54259b2f2b68f71310dec7dbb77950593594f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.2/alter-mcp-linux-arm64.tar.gz"
      sha256 "c9a4bd8c2aba80d0c66eec9914d69ff28651f8939b1b6f88adf5dc88a625f632"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.17.2/alter-mcp-linux-x64.tar.gz"
      sha256 "781d55cf991dda7f48863732901ec8e7ff202036cfc1a25f60c7b5269593c549"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
