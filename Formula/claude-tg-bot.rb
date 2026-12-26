class ClaudeTgBot < Formula
  desc "Run Claude Code via a Telegram userbot (sunset — use pocket-agent)"
  homepage "https://github.com/Spinoza0/claude-tg-bot"
  url "https://github.com/Spinoza0/pocket-agent/archive/refs/tags/v0.12.1.tar.gz"
  sha256 "01ec3c2a9f0df33a0f16abe5eab8376f9e0d3fd0a08154c9cf774b41c3305f41"

  depends_on "python@3"

  def install
    # Put the source tree into libexec so the launch script resolves its venv,
    # lib/env.sh and requirements.txt relative to itself. The bin wrappers exec
    # from libexec, so $PROJECT_DIR points at the real install dir.
    libexec.install Dir["*"]
    (bin/"claude-tg-bot").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/claude-tg-bot" "$@"
    EOS
    (bin/"claude-tg-bot-setup").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/claude-tg-bot-setup" "$@"
    EOS
    chmod 0755, bin/"claude-tg-bot"
    chmod 0755, bin/"claude-tg-bot-setup"
  end

  def caveats
    <<~EOS
      claude-tg-bot is no longer maintained — the project was renamed and
      moved to pocket-agent (same bot, plus OpenCode support):

        brew install Spinoza0/tap/pocket-agent

      This formula stays as the final claude-tg-bot release: launching it
      shows the migration message instead of running the bot.
    EOS
  end

  test do
    # The sunset stub exits before the venv setup — safe to run as-is.
    assert_match "pocket-agent", shell_output("#{bin}/claude-tg-bot")
  end
end
