class Governor < Formula
  desc "Machine-wide build and subagent budget for Claude Code sessions"
  homepage "https://peter3605.github.io/claude-governor/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.20/governor-darwin-arm64"
      sha256 "5a67c7220761cfb0ac686081ee21d27b9faa8cb568f1adbc492bfe47ae5f422f"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.20/governor-darwin-amd64"
      sha256 "f64ed11192909e6db444e144e9d226ff84de8ca86470b1524969b85712ba6ac2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.20/governor-linux-arm64"
      sha256 "e8df979bf2c5abfb12783da29793f618595cf397cab50a2165503ddb4cf04245"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.20/governor-linux-amd64"
      sha256 "ad530bca4e600652c8948afc56db3895ed02a2837c0d68c8a9c3894561c66608"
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
