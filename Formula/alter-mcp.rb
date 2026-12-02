class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "e6bfef7617588c1f16999a93e17ce51f6b42fe0d313d753ae685a4d9a678ddad"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-macos-x64.tar.gz"
      sha256 "371fcbfe8b7fa26e4a980278252c1ba03f71d0d127261a4bee3c54ee7f5d9e99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "3b1dc491b3a5f0a19ea4413108adad2504a0595a97c294e60bc0e15be1a942c9"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-linux-x64.tar.gz"
      sha256 "9a28a6e6444213034a529706dd83a810daa2c86156ba9bb3d69170e0650ed819"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
