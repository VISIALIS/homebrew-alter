# Homebrew Alter

Official Homebrew tap for **Alter** — Multi-chain EVM address intelligence.

## Alter Ecosystem

| # | Interface | Type | Access |
|---|-----------|------|--------|
| 1 | **Alter Desktop** | macOS application | `brew install --cask alter` |
| 2 | **alter-cli** | Interactive CLI | `brew install alter-cli` |
| 3 | **alter-mcp** | MCP server (AI agents) | `brew install alter-mcp` |
| 4 | **Alter Web** | Web application | [app.alter-evm.com](https://app.alter-evm.com/) |
| 5 | **Alter Mobile** | Mobile app (iOS/Android) | [App Store](https://apps.apple.com/) / [Google Play](https://play.google.com/store) |

> This tap distributes **Desktop** (Cask in `Casks/`), **CLI** and **MCP** (Formulas in `Formula/`).
> All three are installed separately — pick what you need.
> Binaries are published on the [VISIALIS/alter Releases page](https://github.com/VISIALIS/alter/releases).

## Quick Start

```bash
# 1. Add the tap (and trust it if your Homebrew asks)
brew tap VISIALIS/alter
brew trust VISIALIS/alter

# 2. Install what you need
brew install --cask alter    # Desktop app (macOS only)
brew install alter-cli       # CLI (macOS + Linux)
brew install alter-mcp       # MCP server for Claude (macOS + Linux)
```

## Products

### Alter Desktop

Visual blockchain address explorer for macOS.

```bash
brew install --cask alter
```

### alter-cli

Command-line address classifier for developers.

```bash
brew install alter-cli

# Usage
alter-cli -a 0x742d35Cc6634C0532925a3b844Bc454e4438f44e
alter-cli -a 0x742d... -a 0xa0Ee... --batch -f json
alter-cli --file addresses.txt -n ethereum -f csv -o results.csv
alter-cli --help
```

### alter-mcp

Model Context Protocol server for Claude AI integration.

```bash
brew install alter-mcp
```

Configure Claude Desktop (`~/Library/Application Support/Claude/claude_desktop_config.json`):

```json
{
  "mcpServers": {
    "alter": {
      "command": "/opt/homebrew/bin/alter-mcp",
      "args": []
    }
  }
}
```

Configure Claude Code (`.mcp.json`):

```json
{
  "mcpServers": {
    "alter": {
      "command": "/opt/homebrew/bin/alter-mcp",
      "args": []
    }
  }
}
```

## Current Release

**Version: 2.4.12**

| Artifact | Platform | Architecture |
|----------|----------|-------------|
| `Alter-2.4.12-macOS-Notarized.dmg` | macOS | Universal |
| `alter-cli-macos-arm64.tar.gz` | macOS | Apple Silicon |
| `alter-cli-macos-x64.tar.gz` | macOS | Intel |
| `alter-mcp-macos-arm64.tar.gz` | macOS | Apple Silicon |
| `alter-mcp-macos-x64.tar.gz` | macOS | Intel |
| `alter-cli-linux-{x64,arm64}.tar.gz` | Linux | x64 / ARM64 |
| `alter-mcp-linux-{x64,arm64}.tar.gz` | Linux | x64 / ARM64 |
| `alter-1.19.0-linux.tar.gz` | Linux (desktop) | x64 |
| `alter-cli-windows-{x64,arm64}.exe` | Windows | x64 / ARM64 |
| `alter-mcp-windows-{x64,arm64}.exe` | Windows | x64 / ARM64 |
| `Alter-1.19.0-windows.zip` / `Alter-1.19.0-windows-arm64.zip` | Windows (desktop) | x64 / ARM64 |

All artifacts are available on the [VISIALIS/alter Releases page](https://github.com/VISIALIS/alter/releases).
Windows binaries are direct downloads (no Homebrew on Windows).

## Update

```bash
brew update && brew upgrade
```

## Repairing a tap cloned before December 2026

The history of this tap was rewritten. A tap cloned before the rewrite cannot
fast-forward: `brew update` stops on a rebase with conflicts in
`Formula/alter-cli.rb`, `Formula/alter-mcp.rb` and `README.md`, and the
formulas then fail to load (`syntax errors found`).

The steps below realign your local tap on the published history without
uninstalling anything. Run them in a terminal; the block stops at the first
failure and leaves the tap untouched from that point.

```sh
(
  set -e
  T="$(brew --repository visialis/alter)"
  G="$(git -C "$T" rev-parse --absolute-git-dir)"
  # 1. Abort an interrupted rebase, only if one is in progress.
  if [ -d "$G/rebase-merge" ] || [ -d "$G/rebase-apply" ]; then
    git -C "$T" rebase --abort
  fi
  # 2. Stop if the tap has local changes.
  if [ -n "$(git -C "$T" status --porcelain)" ]; then
    echo "Stopped: $T has local changes. Nothing was modified." >&2
    exit 1
  fi
  # 3. Back up the tap outside Homebrew's Taps directory.
  B="$(brew --cache)/homebrew-alter-backup-$(date +%Y%m%d%H%M%S)"
  cp -R "$T" "$B"
  echo "Backup: $B"
  # 4. Realign on the published history.
  git -C "$T" fetch origin
  git -C "$T" reset --keep origin/main
)
```

Then update Homebrew and upgrade what you installed:

```sh
brew update
brew upgrade alter-cli alter-mcp   # keep only the formulas you installed
brew upgrade --cask alter          # macOS, if you installed the desktop app
```

Do not use `brew untap --force`: it is not needed.

## Uninstall

```bash
brew uninstall --cask alter
brew uninstall alter-cli
brew uninstall alter-mcp
brew cleanup
```

## Platform Support

| Product | macOS Intel | macOS ARM64 | Linux x64 | Linux ARM64 | Windows x64 | Windows ARM64 |
|---------|:-----------:|:-----------:|:---------:|:-----------:|:-----------:|:-------------:|
| Desktop | Yes | Yes | Yes | - | Yes* | Yes* |
| CLI | Yes | Yes | Yes | Yes | Yes* | Yes* |
| MCP | Yes | Yes | Yes | Yes | Yes* | Yes* |

> \* Windows: direct download from the [Releases page](https://github.com/VISIALIS/alter/releases) (no Homebrew on Windows).

## Troubleshooting

**"No developer tools installed" after `brew install`**: This warning comes from Homebrew itself, not from Alter. It does **not** affect the installation. Your app/CLI is correctly installed. To suppress it:

```bash
xcode-select --install
```

**`kMDItemVersion` returns null for Alter.app**: This is a Spotlight indexing delay, not a missing version. The version is correctly set in `Info.plist`:

```bash
# Verify version directly
defaults read /Applications/Alter.app/Contents/Info.plist CFBundleShortVersionString
# Expected: 2.4.12
```

**"Only 1 cask found"**: The tap contains 3 products across 2 directories. Use `brew search alter` after `brew tap VISIALIS/alter` to see all available packages. If your Homebrew installation has issues, try reinstalling it first (see below).

**Desktop conflicts with App Store version**: Uninstall one before installing the other.

```bash
# Check current installation source
codesign -dv /Applications/Alter.app 2>&1 | grep Authority
```

**MCP not visible in Claude**: Restart Claude Desktop (Cmd+Q, reopen).

**Broken system Homebrew (Ruby crash, permission errors)**: If your system Homebrew is corrupted, reinstall it:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

## Support

- Report issues: [github.com/VISIALIS/alter/issues](https://github.com/VISIALIS/alter/issues)
- Project home: [github.com/VISIALIS/alter](https://github.com/VISIALIS/alter)
