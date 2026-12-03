class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  bottle do
    root_url "https://github.com/VISIALIS/alter/releases/download/v2.4.0"
    sha256                               arm64_tahoe:   "b6ba52b02c0163bc400468eb556e12f69f90b06b57560e9b1c690a2d89a5d54d"
    sha256                               arm64_sequoia: "cd2f20eb784c29b982efd47c0d7f61e6c270c8122290f9780b450dcd473252f6"
    sha256 cellar: :any_skip_relocation, tahoe:         "8d26abff529aa658d57f1ed5332242cc6d821299881e45da98536592243b055a"
    sha256 cellar: :any_skip_relocation, sequoia:       "974885710331be6e016938fd70921c52f6388ef1f4bcf2499a4cb46951510aba"
  end

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "539e2bc7b7cc5fbeae1b9d4ebae0b472b917dd888ddb8147ca091170e8dc30c8"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.0/alter-mcp-macos-x64.tar.gz"
      sha256 "fced2b86ccc6807becb3af00bbc5803a15a21e0fa7b797a2cfb59e00caa262cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "b182449c890629f2fa8fd58485adbc8f37cf4d945d3e13c58cc2b0f66e447df5"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.4.0/alter-mcp-linux-x64.tar.gz"
      sha256 "a3b90251f3dfa479ef6cf1c92a639c549a0c17284afcc82dd1cdbadabe712a31"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
