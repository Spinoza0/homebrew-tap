class PocketAgent < Formula
  desc "Run coding agents (Claude Code / OpenCode) via a Telegram userbot"
  homepage "https://github.com/Spinoza0/pocket-agent"
  url "https://github.com/Spinoza0/pocket-agent/archive/refs/tags/v0.13.0.tar.gz"
  sha256 "5101be824073115e7d1ed9db92cc569c2593ea5f78bed561951ad1fc09799645"
  license "MIT"

  depends_on "python@3"

  def install
    # Put the source tree into libexec so the launch script resolves its venv,
    # lib/env.sh and requirements.txt relative to itself. The bin wrappers exec
    # from libexec, so $PROJECT_DIR points at the real install dir.
    libexec.install Dir["*"]
    (bin/"pocket-agent").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/pocket-agent" "$@"
    EOS
    (bin/"pocket-agent-setup").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/pocket-agent-setup" "$@"
    EOS
    chmod 0755, bin/"pocket-agent"
    chmod 0755, bin/"pocket-agent-setup"
  end

  def caveats
    <<~EOS
      Configure the bot (interactive setup, creates ~/.pocket-agent/config.env):
        pocket-agent-setup
      Then launch it:
        pocket-agent

      The agent backend (claude or opencode) is chosen in the setup
      (AGENT_BACKEND) — one per installation.
    EOS
  end
end
