class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  bottle do
    root_url "https://github.com/VISIALIS/alter/releases/download/v2.3.0"
    sha256                               arm64_tahoe:   "6ebd26dabe79c0d5ce0282e9bc9e7878dd99a3a7f57493ed477a79b6b680d591"
    sha256                               arm64_sequoia: "b119f61c01e41d875da1e5a0cbecdeea9c93b78724300221fcf09a629d1e428c"
    sha256 cellar: :any_skip_relocation, tahoe:         "45d6c2962a8bbb7669c04c9ba8f0b0636f96bf82b86e6e96a3f55af88a552882"
    sha256 cellar: :any_skip_relocation, sequoia:       "b4e7c1ff14ba5a76c053bae3e6cd190a94f247e6f142c5278dd3a0c273b739e4"
  end

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "07ab2a6538d0f4e3eca83d63f1830a997560950b6d4ddb0a67239b74e4b13f53"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.0/alter-mcp-macos-x64.tar.gz"
      sha256 "4e0d8ce1dc1cbadb9eddcc94fe42b7c06c4206cb8b4cb547cdcaa83684f6cfc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "328c0c20c40312d677e65a8d1d9bf05c030b2709a430cc3bfdea77914876b380"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.3.0/alter-mcp-linux-x64.tar.gz"
      sha256 "bd9281b00909c805fffe9c3b7d9d225fcabfac1249360dea611487dc06d0da58"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
