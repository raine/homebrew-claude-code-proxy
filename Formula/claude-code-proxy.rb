class ClaudeCodeProxy < Formula
  desc "Local proxy: Claude Code to ChatGPT subscription via Codex Responses API"
  homepage "https://github.com/raine/claude-code-proxy"
  version "0.1.51"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/claude-code-proxy/releases/download/v0.1.51/claude-code-proxy-darwin-arm64.tar.gz"
      sha256 "81b5e48c65bd696f8c1408cc9f340d431237a2e6067eef4a2c30164c57f9605b"
    else
      url "https://github.com/raine/claude-code-proxy/releases/download/v0.1.51/claude-code-proxy-darwin-amd64.tar.gz"
      sha256 "f0461fcc1faba25bf7a1ca48b29d5e434f0370732a1c8a3f903979198513e0b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/raine/claude-code-proxy/releases/download/v0.1.51/claude-code-proxy-linux-arm64.tar.gz"
      sha256 "2ca47ddeb7f3bbdbb712f539f801c8b7085004c4ccf45160b777fe8afcd87764"
    else
      url "https://github.com/raine/claude-code-proxy/releases/download/v0.1.51/claude-code-proxy-linux-amd64.tar.gz"
      sha256 "df109bc8030a63d617c37f0c1feeb4f104a9d8b59995de1a79d8e668d424eb01"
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
