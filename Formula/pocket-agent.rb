class PocketAgent < Formula
  desc "Run coding agents (Claude Code / OpenCode) via a Telegram userbot"
  homepage "https://github.com/Spinoza0/pocket-agent"
  url "https://github.com/Spinoza0/pocket-agent/archive/refs/tags/v0.33.0.tar.gz"
  sha256 "b5ddf1e1804bec0a6b423f0509479b7bb6616c55e2999bb96cfe2724aa9c7a92"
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
    (bin/"pocket-agent-service").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/pocket-agent-service" "$@"
    EOS
    chmod 0755, bin/"pocket-agent"
    chmod 0755, bin/"pocket-agent-setup"
    chmod 0755, bin/"pocket-agent-service"
  end

  def caveats
    <<~EOS
      Configure the bot (interactive setup, creates ~/.pocket-agent/config.env):
        pocket-agent-setup
      Then launch it:
        pocket-agent
      Or run it as a system service (systemd on Linux, launchd on macOS;
      logs go to the system journal / log file):
        pocket-agent-service install|uninstall|start|stop|restart|status|logs

      The agent backend (claude or opencode) is chosen in the setup
      (AGENT_BACKEND) — one per installation.
    EOS
  end

  test do
    # The launch scripts need a config.env and a Telegram login to run fully,
    # so the test verifies the install layout instead.
    assert_path_exists libexec/"pocket-agent"
    assert_path_exists libexec/"pocket-agent-setup"
    assert_path_exists libexec/"pocket-agent-service"
    assert_path_exists libexec/"lib/env.sh"
  end
end
