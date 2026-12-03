class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.2"
  license "MIT"

  bottle do
    root_url "https://github.com/VISIALIS/alter/releases/download/v2.2.2"
    sha256                               arm64_tahoe:   "8eb59e895d4ef42cb3d31732d6c0981c70964699017fdb65c67df7a1292d8abe"
    sha256                               arm64_sequoia: "7e9b39d659fdc56d11d9bfa51d6cdc27bfcaaddaad10b5533f3036e4c954a43d"
    sha256 cellar: :any_skip_relocation, tahoe:         "bb9e382fdb3d80acc64ae64fc3372bf9b336de82a1a2f078ffcba9ef45d76be5"
    sha256 cellar: :any_skip_relocation, sequoia:       "c4bcdc08ea737c4de729c4669adba9c1629a1c702401c82f1a59387788e74504"
  end

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.2/alter-mcp-macos-arm64.tar.gz"
      sha256 "b0714eb8ca844ceed7fbddff6c95eb934a3f75564031fa5203f2b23672a5c837"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.2/alter-mcp-macos-x64.tar.gz"
      sha256 "a5e5defe2e74820c1f9240eb2fc57bc52ee05b364475cc088381b8feadab6ab4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.2/alter-mcp-linux-arm64.tar.gz"
      sha256 "a8407103f0d5516e93f55a1dae5cb3a2efe1a972ed3ceb09666043c38e8288f3"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.2/alter-mcp-linux-x64.tar.gz"
      sha256 "9f53e70d720765121f109662a1d9fdb0020a9e8a1bf15cba6bd31484326224d9"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
