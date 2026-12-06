class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "2dcfa54201b87b8a79d2ba3b4331d2bd7525df6ee6ff213501a2afe59179d7f2"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.1/alter-mcp-macos-x64.tar.gz"
      sha256 "66c16bf4755632ffeef52d1cb238e62d68082a2cc9491c8a511960b71e04e474"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "3ad390c1c698bdf693d392b01204952af5974c17e8c08755739d0ac76a4fef7a"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.7.1/alter-mcp-linux-x64.tar.gz"
      sha256 "e254e7e08dc34b599bc4315512280ae65a58fac7ab5919f53dd7c48fe95d2cda"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
