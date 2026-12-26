class LokiMode < Formula
  desc "Autonomous coding agent platform CLI for Claude Code, the Claude Agent SDK and opencode"
  homepage "https://github.com/asklokesh/loki-mode"
  url "https://github.com/asklokesh/loki-mode/releases/download/v13.98.0/loki-mode-13.98.0.tar.gz"
  sha256 "abdf0546369ea13bf2d244deb175449dc3bdde5268312db94ad1b4aa176928f2"
  license "BUSL-1.1"

  depends_on "node"
  depends_on "oven-sh/bun/bun"

  def install
    libexec.install Dir["*"]
    # bin/loki is the Bun-aware shim (v7.4.2 BUG-4); link it, not autonomy/loki.
    bin.install_symlink libexec/"bin/loki" => "loki"
  end

  def caveats
    <<~EOS
      Claude Code: limited, on a stand-in model (missing: a run in a real container (this one ran on the suite's stand-in docker), usage reporting, structured output, case issue-text-is-data (not run)).
      The Claude Agent SDK: limited, on a stand-in model (missing: a run in a real container (this one ran on the suite's stand-in docker), case issue-text-is-data (not run)).
      opencode: limited, on a stand-in model (missing: a run in a real container (this one ran on the suite's stand-in docker), structured output, case issue-text-is-data (not run)).
    EOS
  end

  test do
    system "#{bin}/loki", "--version"
  end
end
