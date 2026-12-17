class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.4/alter-mcp-macos-arm64.tar.gz"
      sha256 "3b8278e4ed271a4ec73431ad2e12e797a5872cc673772113c52d3a725ecb2458"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.4/alter-mcp-macos-x64.tar.gz"
      sha256 "1970fdea37a9ccbc48005b7546bc7e825cfdc2d96960b0af3d795b13f4dc7203"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.4/alter-mcp-linux-arm64.tar.gz"
      sha256 "636f352236827410e8638475cb0fdacbd700aa334aa5c6979588b7738c3a9fd8"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.4/alter-mcp-linux-x64.tar.gz"
      sha256 "b06d1c03f115e68f576af54ce8267745be4876381b249a1b85527a2f1f271493"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
