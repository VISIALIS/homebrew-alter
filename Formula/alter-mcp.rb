class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.8.0/alter-mcp-macos-arm64.tar.gz"
      sha256 "826b86e1b6443de8c52fb1f9f1ac24d1aee969bfe1a7a5eef6724d583edd0eb7"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.8.0/alter-mcp-macos-x64.tar.gz"
      sha256 "2cf39729f49e71ce7645b3723709aeac0f736be001ac39752954e41211b6661b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.8.0/alter-mcp-linux-arm64.tar.gz"
      sha256 "57ec000092b453c28880a2914cb356052a1fec729ba7dfd0a4cbbac44c177c2b"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.8.0/alter-mcp-linux-x64.tar.gz"
      sha256 "a35303c1ec0c8e72120a6b1d3691b10cd50e276c5c733a5d4f086b49281d3b4c"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
