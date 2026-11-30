class Governor < Formula
  desc "Machine-wide build and subagent budget for Claude Code sessions"
  homepage "https://peter3605.github.io/claude-governor/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.11/governor-darwin-arm64"
      sha256 "35a6e5f63ab11a2461a413a1cb108c1160bc558bced759faee7b335b0b1582c1"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.11/governor-darwin-amd64"
      sha256 "d5c4c2641c4dd1ff73eacd8f570114c1139cc45564761260cd677d7aa3739ef0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.11/governor-linux-arm64"
      sha256 "ec36cbd18983e5f80a47e37f3f43518c7acddf5e853eacaef86238c570d6a9e4"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.11/governor-linux-amd64"
      sha256 "8f5d4e7bac688cfeecbfb305c27e56ce193be92299453f80c810026a23cbd643"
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
