class Formanator < Formula
  desc "Submit Forma <https://joinforma.com> benefit claims from the command line and Model Context Protocol (MCP) clients, with support for AI-powered receipt analysis with an LLM or Jev."
  homepage "https://github.com/timrogers/formanator"
  version "5.4.1"
  url 'https://github.com/timrogers/formanator/archive/refs/tags/v5.4.1.tar.gz'
  sha256 '661a1cfb421fa0f7f32c4e6873871c1bc2948f66a092544628c5ae2fbecaad58'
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
