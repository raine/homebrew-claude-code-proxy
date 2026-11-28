class ClaudeCodeProxy < Formula
  desc "Local proxy: Claude Code to ChatGPT subscription via Codex Responses API"
  homepage "https://github.com/raine/claude-code-proxy"
  version "0.1.50"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/claude-code-proxy/releases/download/v0.1.50/claude-code-proxy-darwin-arm64.tar.gz"
      sha256 "323e410c9a75ede624df50674741acac6a08ca1d8e3e069bc328db622e248ae9"
    else
      url "https://github.com/raine/claude-code-proxy/releases/download/v0.1.50/claude-code-proxy-darwin-amd64.tar.gz"
      sha256 "2b88494114e5a3906cdfdb2d2d86653b80e464a04a2f916a6eccf58f2fa60128"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/raine/claude-code-proxy/releases/download/v0.1.50/claude-code-proxy-linux-arm64.tar.gz"
      sha256 "33819b7479a1c7ce4b30638e178300a8cdfae294c9f87e9a927f40efe7c30e83"
    else
      url "https://github.com/raine/claude-code-proxy/releases/download/v0.1.50/claude-code-proxy-linux-amd64.tar.gz"
      sha256 "619867cff95edb135c1932f7265beb3ddcf72142920adc4a00dd23a0cde93d93"
    end
  end

  def install
    bin.install "claude-code-proxy"
  end

  service do
    state_home = ENV.fetch("XDG_STATE_HOME", "#{Dir.home}/.local/state")

    run [opt_bin/"claude-code-proxy", "serve", "--no-monitor"]
    keep_alive true
    environment_variables XDG_STATE_HOME: state_home
    log_path "#{state_home}/claude-code-proxy/service.log"
    error_log_path "#{state_home}/claude-code-proxy/service.log"
  end

  test do
    assert_match version.to_s, shell_output("\#{bin}/claude-code-proxy --version")
  end
end
