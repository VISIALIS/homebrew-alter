class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.0.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.0.5/alter-mcp-macos-arm64.tar.gz"
      sha256 "67f6b12fb3065a0ac61e3b063167ef14179513ac6f8ff89206186fde6da56fd3"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.0.5/alter-mcp-macos-x64.tar.gz"
      sha256 "9db5a2260820f2db5e53374cae2c0a9641145caa5086e77deb3993c9d87e47a1"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
