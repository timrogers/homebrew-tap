class Formanator < Formula
  desc "Submit Forma <https://joinforma.com> benefit claims from the command line and Model Context Protocol (MCP) clients, with support for AI-powered receipt analysis with an LLM or Jev."
  homepage "https://github.com/timrogers/formanator"
  version "5.5.1"
  url 'https://github.com/timrogers/formanator/archive/refs/tags/v5.5.1.tar.gz'
  sha256 '9671de51cd86e4484f0c2b8295a30ab574f388d1caf37ff47ae6d0fa7fd85143'
  license "MIT"
  head "https://github.com/timrogers/formanator.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/formanator --version")
    assert_match "Usage: formanator <COMMAND>", shell_output("#{bin}/formanator help")
  end
end
