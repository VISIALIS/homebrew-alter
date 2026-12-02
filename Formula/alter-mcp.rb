class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  version "2.2.1"
  license "MIT"

  bottle do
    root_url "https://github.com/VISIALIS/alter/releases/download/v2.2.1"
    sha256                               arm64_tahoe:   "26ea19ad5953d49d5d52f89fada63c26d9efa1b7bcbee9e1044710cb7e6b319a"
    sha256                               arm64_sequoia: "c993ea97918b9cb811c4ec5fc4bd3adb61b94bdedd3ff7dd9731cdcb5746a8f9"
    sha256 cellar: :any_skip_relocation, tahoe:         "e5d2cadf486e0bff15f58d0e8b1dfd1421f27aa30be2e09dd38a3bb60f147c0c"
    sha256 cellar: :any_skip_relocation, sequoia:       "57eecfc843d4dd2dabf5592c7cb64e88c353649bf5224ffc7daef3f85d24b951"
  end

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "f43cac5366397ea723f5ddfd1f9dc95c9f77b7fdc3aada0005a431c7e37d77ab"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.1/alter-mcp-macos-x64.tar.gz"
      sha256 "dc899db1975528e5fc374a9e3e4a89ba2bc7b3cb0191965bf5ac74b025d89093"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "225d32f3e4d388cdc77a25408acdc2d9d8424f399dee2a8c77c5df4add062b58"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.2.1/alter-mcp-linux-x64.tar.gz"
      sha256 "11bc37d3db1dcb927ff4ca632f2a24164c155bdc345ff1ace6d5e393972abcd0"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
