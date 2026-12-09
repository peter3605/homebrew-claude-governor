class Governor < Formula
  desc "Machine-wide build and subagent budget for Claude Code sessions"
  homepage "https://peter3605.github.io/claude-governor/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.17/governor-darwin-arm64"
      sha256 "37577dba42f9f9cbbce818082fe69a5c44f4578cb7c8d4097971d1a5a32bcf4e"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.17/governor-darwin-amd64"
      sha256 "2521c421b97bcaf69933bc1ae1f7ce33d87bb27b6f98e241ebf045ebf4cb97c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.17/governor-linux-arm64"
      sha256 "3d642fd34ccedd7460865ad09b014a313336ed68e10b53eca0c8aeca88bafede"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.17/governor-linux-amd64"
      sha256 "be27871998103a08f8f28ba0b9feb2a947a1a0446dfb6de3f6976ca1cb09e93b"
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
