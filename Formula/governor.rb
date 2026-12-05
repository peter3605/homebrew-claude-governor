class Governor < Formula
  desc "Machine-wide build and subagent budget for Claude Code sessions"
  homepage "https://peter3605.github.io/claude-governor/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.14/governor-darwin-arm64"
      sha256 "17b835c43ed1c37f702257ca9b215c890ed7bb2bd94b835178b34e06891ab3e9"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.14/governor-darwin-amd64"
      sha256 "ecdfd42760ac32ba8a0b723d164b632303377802fea35bfe25a42daf89def5e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.14/governor-linux-arm64"
      sha256 "bf0f543a33fc709c8572cc7a086dd996774ca8333386f64b8504cef318580c94"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.14/governor-linux-amd64"
      sha256 "3825cc3a02a7e39c33467eae2c1d66a283e7ee8044213482ab34d10e0beb8631"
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
