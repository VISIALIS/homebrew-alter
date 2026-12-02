class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.0"
  license "MIT"

  bottle do
    root_url "https://github.com/VISIALIS/alter/releases/download/v2.2.0"
    sha256                               arm64_tahoe:   "9af64edc0592f7c2e84dac801e13f2538712456c04385e18ddf003261bd2472b"
    sha256                               arm64_sequoia: "04a6bcc303556fbd7024d18fc4ce083f990c9eeb0cd5af0d796531809830fb17"
    sha256 cellar: :any_skip_relocation, tahoe:         "2189f6b80f9aeabcd51271d5d55a9839e3e60d2a592a3dcff2d5411d5caad31f"
    sha256 cellar: :any_skip_relocation, sequoia:       "35bc7d5cda4da8f0eb6750eeb21eb7449733425f6029b4f29f512da136474b1b"
  end

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "4cb1eef1cae58a231e98d6222c557fd5701e0c40502a6f840c0ccdbf3b46cc23"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-macos-x64.tar.gz"
      sha256 "71957f72ce3b19f5d388ceae738c4a8a5c4bea38cc29dd53d5d331ad3a1982d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "1f1b618a6968263e3b350cfac216d14dbd9df38c11a99fb9d276538d940292df"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.0/alter-mcp-linux-x64.tar.gz"
      sha256 "ec1dda1660b38a9798d9f91b1a4b6a2dec163198bdcab6d7a06ca91d5ca70c2c"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
