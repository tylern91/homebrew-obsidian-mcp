# Homebrew formula template for obsidian-mcp.
#
# This file lives in the obsidian-mcp-server source repo at
# packaging/homebrew/obsidian-mcp.rb.template. scripts/update-homebrew-formula.sh
# renders it (substituting the OBSIDIAN_MCP_* placeholders below) into
# packaging/homebrew/obsidian-mcp.rb, then pushes that rendered copy to the
# Homebrew tap (github.com/tylern91/homebrew-obsidian-mcp) on each release.
# Never edit packaging/homebrew/obsidian-mcp.rb directly — it's a generated
# file, not the template.
#
# Install:
#   brew tap tylern91/obsidian-mcp
#   brew install obsidian-mcp
class ObsidianMcp < Formula
  desc "Filesystem-based MCP server for Obsidian vaults"
  homepage "https://github.com/tylern91/obsidian-mcp-server"
  license "Apache-2.0"

  on_macos do
    on_arm do
      # darwin-arm64 (macOS, Apple Silicon)
      url "https://github.com/tylern91/obsidian-mcp-server/releases/download/v0.5.0/obsidian-mcp-v0.5.0-darwin-arm64.tar.gz"
      sha256 "06018fff3d206efa22dfce72f6a959cd5b7e919cf36a574cb86dd5a3d8dbed66"
      version "0.5.0"
    end
    on_intel do
      # darwin-amd64 (macOS, Intel)
      url "https://github.com/tylern91/obsidian-mcp-server/releases/download/v0.5.0/obsidian-mcp-v0.5.0-darwin-amd64.tar.gz"
      sha256 "bf704f9d6da7c1dbe11d9a911356e3f1764d7f0a461249b618ff512b0bef0add"
      version "0.5.0"
    end
  end

  on_linux do
    on_intel do
      # linux-amd64 (Linux, Intel/AMD 64-bit)
      url "https://github.com/tylern91/obsidian-mcp-server/releases/download/v0.5.0/obsidian-mcp-v0.5.0-linux-amd64.tar.gz"
      sha256 "1125da88f7903f83f1eef2eab75c36cb1869d701a801e56701e6cf9549618888"
      version "0.5.0"
    end
    on_arm do
      # linux-arm64 (Linux, arm64)
      url "https://github.com/tylern91/obsidian-mcp-server/releases/download/v0.5.0/obsidian-mcp-v0.5.0-linux-arm64.tar.gz"
      sha256 "081d79d9740253007b2a26f879261afbb8ef405563f227353a9ad807d91c923b"
      version "0.5.0"
    end
  end

  def install
    bin.install "obsidian-mcp"
  end

  test do
    system "#{bin}/obsidian-mcp", "--version"
  end
end
