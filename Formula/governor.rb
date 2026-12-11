class Governor < Formula
  desc "Machine-wide build and subagent budget for Claude Code sessions"
  homepage "https://peter3605.github.io/claude-governor/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.21/governor-darwin-arm64"
      sha256 "833d075ad50a4b3a1874c792f8ed5df4d6fe7fad35b8ea1a369ae61fe74c2a77"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.21/governor-darwin-amd64"
      sha256 "c37741bcff1f7527761b3f80a352a27a611dbc0272e378cc6337e73407ce3555"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.21/governor-linux-arm64"
      sha256 "81b8c345794563765143e12a0a30abf4326091e8f9e8ee4f4026f8f21ced04a4"
    end
    on_intel do
      url "https://github.com/peter3605/claude-governor/releases/download/v0.1.21/governor-linux-amd64"
      sha256 "524ac1a982b2db247dcc7ed094b52a1dd76d0afd44b15658e8f5098e30050da4"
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
