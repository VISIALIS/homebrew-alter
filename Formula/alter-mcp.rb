class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.3/alter-mcp-macos-arm64.tar.gz"
      sha256 "070a0d906d3fdc46b4d8f4646460265babd6142bdd5c61a66ba443b732d05990"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.3/alter-mcp-macos-x64.tar.gz"
      sha256 "f874bae61bd1ed608fa62a84143224e6f96cdf74ecfc8a88f79c70076f05a4d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.3/alter-mcp-linux-arm64.tar.gz"
      sha256 "08aa6a9398294df131d7cc610ce532e87c229ebd55eb7a38722ffa71479bffed"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.13.3/alter-mcp-linux-x64.tar.gz"
      sha256 "85daa62910a44f4ba3c5ae3b724eba21364a04899a89d4245adca250de5a34f1"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
