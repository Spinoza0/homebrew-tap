class PocketAgent < Formula
  desc "Run coding agents (Claude Code / OpenCode) via a Telegram userbot"
  homepage "https://github.com/Spinoza0/pocket-agent"
  url "https://github.com/Spinoza0/pocket-agent/archive/refs/tags/v0.14.1.tar.gz"
  sha256 "3bf4fc6868ebe9edaa92faf1358232ab1bbf2388a2fdef2ec447cd46a0dee825"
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

  test do
    # The launch scripts need a config.env and a Telegram login to run fully,
    # so the test verifies the install layout instead.
    assert_path_exists libexec/"pocket-agent"
    assert_path_exists libexec/"pocket-agent-setup"
    assert_path_exists libexec/"lib/env.sh"
  end
end
