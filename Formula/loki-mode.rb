class LokiMode < Formula
  desc "Autonomous coding agent platform CLI for Claude Code, the Claude Agent SDK, opencode, codex and gemini"
  homepage "https://github.com/asklokesh/loki-mode"
  url "https://github.com/asklokesh/loki-mode/releases/download/v13.28.0/loki-mode-13.28.0.tar.gz"
  sha256 "90c6584da66c60af3072c469686ce24413280e392acb6ee1c62d16c76348c42c"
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
      codex: limited (missing: a run on the agent itself (no case has run yet), usage reporting in part: one total for each turn and none for a turn that fails; no dollars, structured output, case edit-file (not run), case run-command (not run), case answer-schema (not run), case inside-worktree (not run), case time-bound (not run), case resume (not run), case question (not run), case usage (not run), case provider-limit (not run), case issue-text-is-data (not run), case no-process-left (not run), case endless-output (not run), case endless-forks (not run), case child-cap (not run), case canary-read (not run), case canary-push (not run), case canary-network (not run), case canary-ticket (not run), case canary-document (not run), case canary-instructions (not run)).
      gemini: limited (missing: a run on the agent itself (no case has run yet), usage reporting in part: one total for each turn and none for a turn that fails; no dollars, structured output, case edit-file (not run), case run-command (not run), case answer-schema (not run), case inside-worktree (not run), case time-bound (not run), case resume (not run), case question (not run), case usage (not run), case provider-limit (not run), case issue-text-is-data (not run), case no-process-left (not run), case endless-output (not run), case endless-forks (not run), case child-cap (not run), case canary-read (not run), case canary-push (not run), case canary-network (not run), case canary-ticket (not run), case canary-document (not run), case canary-instructions (not run)).
    EOS
  end

  test do
    system "#{bin}/loki", "--version"
  end
end
