class Governor < Formula
  desc "Machine-wide build and subagent budget for Claude Code sessions"
  homepage "https://peter3605.github.io/claude-governor/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.15/governor-darwin-arm64"
      sha256 "d7b2935decf22661d6a223703749ecb055973dceb50eb7ae3b0d7c9802adc727"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.15/governor-darwin-amd64"
      sha256 "a55d76864c14f5893b33eeb648b6c770fb54cc1c710eaaf95be432df2dc6cef2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.15/governor-linux-arm64"
      sha256 "38bd5f9d8122081343eb4b28d32740da5a8779d752986eeaf4b7e937d5f95ebd"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.15/governor-linux-amd64"
      sha256 "eb94c908b04bc6068095b765914f7519de0b520f62509104321ea3186a7132b7"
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
