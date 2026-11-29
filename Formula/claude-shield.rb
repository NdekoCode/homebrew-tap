class ClaudeShield < Formula
  desc "Token-saving guardrails and multi-session runs for Claude Code"
  homepage "https://github.com/NdekoCode/claude-shield"
  # Homebrew reads "64-apple-darwin" from the x86_64 archive names, so the version is named here.
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NdekoCode/claude-shield/releases/download/v0.2.0/claude-shield-aarch64-apple-darwin.tar.gz"
      sha256 "dab49e58e8bef76a5c89ad554b6a12da52c24913b315b466e9268e4a4b96c698"
    end
    on_intel do
      url "https://github.com/NdekoCode/claude-shield/releases/download/v0.2.0/claude-shield-x86_64-apple-darwin.tar.gz"
      sha256 "857a3473bcf9b7a24c83c41e8d8e08adf7253723fa8c08c3822a040d6f1272a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NdekoCode/claude-shield/releases/download/v0.2.0/claude-shield-aarch64-unknown-linux-musl.tar.gz"
      sha256 "51d3c56d2f67f343018d5dfd8e4a6868852ad559e29e8baa2960dc2ef6518b13"
    end
    on_intel do
      url "https://github.com/NdekoCode/claude-shield/releases/download/v0.2.0/claude-shield-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4d1c873fc5095b61b62cb03ce511ec86e64f7f8e70626b240043ecb966b22ed5"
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
