class AlterMcp < Formula
  desc "MCP server for Claude Desktop/Code - multi-chain EVM address classification"
  homepage "https://github.com/VISIALIS/alter"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.6/alter-mcp-macos-arm64.tar.gz"
      sha256 "4ba58a9df2578500b089baefc511baf476aedac4c52ec634c571c789c6820926"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.6/alter-mcp-macos-x64.tar.gz"
      sha256 "d927ed16a0a00c75978db14a3c305ab338d24ab6e2c0c1aa4c111e5eb5aecd8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.6/alter-mcp-linux-arm64.tar.gz"
      sha256 "6c14e43402d103297210eaa9b13ad6a2ba0f8200718c3d36130f26347fcdc653"
    end
    on_intel do
      url "https://github.com/VISIALIS/alter/releases/download/v2.22.6/alter-mcp-linux-x64.tar.gz"
      sha256 "741bb0909e865ef485b15e6785574016112b19424e925a6d8ef0b4ec86f44324"
    end
  end

  def install
    bin.install "alter-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alter-mcp --version")
  end
end
