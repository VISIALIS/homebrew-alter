class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.1/alter-mcp-macos-arm64.tar.gz"
      sha256 "554aa64f04971f2101786be87031477fcd5b22dc280e5a5c83914b18d632ca21"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.1/alter-mcp-macos-x64.tar.gz"
      sha256 "2d86e275a820ae1e524a17e167e74acfe7e0471a2e7b7db8f3f0845d472583d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.1/alter-mcp-linux-arm64.tar.gz"
      sha256 "a636c15c71be4760c5c1d95ca456b49b963161b0500c32e86846120ea9e391eb"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.23.1/alter-mcp-linux-x64.tar.gz"
      sha256 "45d3bad4f3943e5a149ef0a8debd67ac1e021f6812fe6b956348c5cdc70f36ba"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
