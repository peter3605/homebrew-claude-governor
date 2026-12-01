class Governor < Formula
  desc "Machine-wide build and subagent budget for Claude Code sessions"
  homepage "https://peter3605.github.io/claude-governor/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.13/governor-darwin-arm64"
      sha256 "690e94d19cfaaa7f20c9d2ab9af8a54f37df9a5d35552f62835536141d7c00b4"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.13/governor-darwin-amd64"
      sha256 "e90f680b52600b4d46f4406ed357935b830e469f200b87bb9a53b831388ddabb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.13/governor-linux-arm64"
      sha256 "3d7f3d0011508bf358d52880addcb6bd1e35afa4be3cc0df4e8ef94c4c87fc46"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.13/governor-linux-amd64"
      sha256 "ab629eb818edcca7df9a35b67f0678e24c6ebba8fa8850d7ee9266ba44dbe66f"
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
