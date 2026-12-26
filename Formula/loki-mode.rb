class LokiMode < Formula
  desc "Autonomous coding agent platform CLI for Claude Code, the Claude Agent SDK and opencode"
  homepage "https://github.com/asklokesh/loki-mode"
  url "https://github.com/asklokesh/loki-mode/releases/download/v13.98.1/loki-mode-13.98.1.tar.gz"
  sha256 "56d9771bcc6a1e3393012b3e054ed027c668d3bcab3979d112cfe4726948a436"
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
