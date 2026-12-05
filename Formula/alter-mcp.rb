class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.10/alter-mcp-macos-arm64.tar.gz"
      sha256 "14d29cf1f421ba82af94be02d63ffece93732a58cb0b1b33ccaf34655145f895"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.10/alter-mcp-macos-x64.tar.gz"
      sha256 "8065d265a88c39cf54045595f67d24db2f50745e77fdeace8ee5a8e9d68be568"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.10/alter-mcp-linux-arm64.tar.gz"
      sha256 "f329f54c232e0d3620f3d1689ced74ad61c3fd33a4f0438227feb7a102d601a7"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.10/alter-mcp-linux-x64.tar.gz"
      sha256 "72184a8bcdd4f77d6b9b519b3512c8a0b99518b3e49a194c8b6f564d87217961"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
