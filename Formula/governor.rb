class Governor < Formula
  desc "Machine-wide build and subagent budget for Claude Code sessions"
  homepage "https://peter3605.github.io/claude-governor/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.10/governor-darwin-arm64"
      sha256 "2485d6717ab1e9605893cc95eb1259c51c4d3399a6eef4e93c9f24ac69385504"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.10/governor-darwin-amd64"
      sha256 "cbf28de31cfb143bfa7f384b4514ba26a266709c8ad10f7815495744722dfe12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.10/governor-linux-arm64"
      sha256 "dda0f36bde826dfc70be9af76f78751bd0e2d9400ce65227c0f9926802a4b6c5"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.10/governor-linux-amd64"
      sha256 "8ed6d2d3c49d9af6ff4a553e6e846e4745aae10980a58dd0d59553f790fc32ae"
    end
  end

  def install
    bin.install Dir["governor-*"].first => "governor"
  end

  def caveats
    <<~EOS
      This installs the binary only. To govern Claude Code sessions, and after
      every upgrade, run:
        #{opt_bin}/governor install
      By full path: once installed, governor on PATH can be the previous build.
      It writes a plugin to ~/.claude/skills/build-governor/, merges a statusLine key into
      ~/.claude/settings.json (after backing it up), and starts the daemon.
      Undo all of it with: governor uninstall
      Something wrong? Run governor doctor --report and paste it into an issue:
        https://github.com/peter3605/claude-governor/issues
    EOS
  end

  test do
    assert_match "governor #{version}", shell_output("#{bin}/governor version")
  end
end
