class Governor < Formula
  desc "Machine-wide build and subagent budget for Claude Code sessions"
  homepage "https://peter3605.github.io/claude-governor/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.18/governor-darwin-arm64"
      sha256 "347700a787aabdda178555b97b46958a921c0c497c1ef373b044b400f50db025"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.18/governor-darwin-amd64"
      sha256 "2f4c9aaa06688793ba7dff858764e2118027004c7af92e03844279af5c4f376b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.18/governor-linux-arm64"
      sha256 "c811678539d050c2d8d8cc07187e1050c2f093e2e89212e14ddab90c6c56f793"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.18/governor-linux-amd64"
      sha256 "567615ff1ab266dc15d47d53664fdf18f9592c84cbb6485e96d0ce0878c63edf"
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
