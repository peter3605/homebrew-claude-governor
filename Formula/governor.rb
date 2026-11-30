class Governor < Formula
  desc "Machine-wide build and subagent budget for Claude Code sessions"
  homepage "https://peter3605.github.io/claude-governor/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.12/governor-darwin-arm64"
      sha256 "8cdec3f8fa60f2e73f1c2bf7b292a977809581597787c826a17878cae2181f99"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.12/governor-darwin-amd64"
      sha256 "cd4b0812a0e7d43e9d0789dea673a520b4b113a91820091e65d1c4310c00ce63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.12/governor-linux-arm64"
      sha256 "764a0db7c91163b51ceaf2d4657ad7a9d822517dacb09f321aeaa285745adf97"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.12/governor-linux-amd64"
      sha256 "7f0f29342bdd6c1ead96142bf98aad7d0edf4441d089929e2fe1d090035f0345"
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
