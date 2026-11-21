class ClaudeCodeProxy < Formula
  desc "Local proxy: Claude Code to ChatGPT subscription via Codex Responses API"
  homepage "https://github.com/raine/claude-code-proxy"
  version "0.1.49"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/claude-code-proxy/releases/download/v0.1.49/claude-code-proxy-darwin-arm64.tar.gz"
      sha256 "1ec7a82ec278dce256175dd41b452faea380e71c607e376a4a7b7fb54ad046f7"
    else
      url "https://github.com/raine/claude-code-proxy/releases/download/v0.1.49/claude-code-proxy-darwin-amd64.tar.gz"
      sha256 "73101764d26859de4773d50b9cf0dc34e79a14172f97bb24f111f58db8253653"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/raine/claude-code-proxy/releases/download/v0.1.49/claude-code-proxy-linux-arm64.tar.gz"
      sha256 "d5dd080c13eec691b8b1fd028bcb642dcc0dc7fe89268244e63466b413f057e0"
    else
      url "https://github.com/raine/claude-code-proxy/releases/download/v0.1.49/claude-code-proxy-linux-amd64.tar.gz"
      sha256 "fe2d7c8f15daa0b07e38135e33db2da4fc3914f5f72f55a2df9ed69f9d6a7622"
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
