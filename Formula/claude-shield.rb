class ClaudeShield < Formula
  desc "Token-saving guardrails and multi-session runs for Claude Code"
  homepage "https://github.com/NdekoCode/claude-shield"
  # Homebrew reads "64-apple-darwin" from the x86_64 archive names, so the version is named here.
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NdekoCode/claude-shield/releases/download/v0.1.0/claude-shield-aarch64-apple-darwin.tar.gz"
      sha256 "d9e4dee274de45bed5d6ea46b6dea25d5357eb496305cd91af5094fe12383abb"
    end
    on_intel do
      url "https://github.com/NdekoCode/claude-shield/releases/download/v0.1.0/claude-shield-x86_64-apple-darwin.tar.gz"
      sha256 "aa6b82f435653a02a86c6be5536fd87ef19abc7880a2499fc9f9d0369d6a0cc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NdekoCode/claude-shield/releases/download/v0.1.0/claude-shield-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bfd98b59ec599ae30ca5ddd9dab662352ccd415065a1809016f561888bad642f"
    end
    on_intel do
      url "https://github.com/NdekoCode/claude-shield/releases/download/v0.1.0/claude-shield-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bb9cc03b0ba4f6897dacb632adb2948d6a7747ad65e1edf83a1b8154537b90d0"
    end
  end

  def install
    bin.install "claude-shield"
  end

  def caveats
    <<~EOS
      To add the hooks, skills and agents to Claude Code, run:
        claude-shield install
      Run it again after each `brew upgrade claude-shield`.
    EOS
  end

  test do
    assert_match "claude-shield #{version}", shell_output("#{bin}/claude-shield --version")
  end
end
