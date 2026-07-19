class ClaudeSessions < Formula
  desc "Fast cross-project session picker for Claude Code (FTS5 search + fzf)"
  homepage "https://github.com/kkauf/claude-sessions"
  url "https://github.com/kkauf/claude-sessions/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "dc4080cc29f7dead3a355484d9acbe205132e79e820d66840f9f65ef18754710"
  license "MIT"
  head "https://github.com/kkauf/claude-sessions.git", branch: "main"

  depends_on "fzf"
  depends_on "jq"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"claude-sessions"
  end

  def caveats
    <<~EOS
      Requires python3 (macOS: included with the Xcode Command Line Tools).

      Optional native macOS app (Dock-icon picker, no terminal):
        bash #{opt_libexec}/build-app.sh --install
    EOS
  end

  test do
    system "bash", "-n", libexec/"claude-sessions"
    system "python3", "-c", "import ast; ast.parse(open('#{libexec}/session_indexer.py').read())"
  end
end
