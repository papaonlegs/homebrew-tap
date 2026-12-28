class Moult < Formula
  desc "Notes shared by agents on one machine"
  homepage "https://github.com/papaonlegs/moult"
  if OS.mac?
    url "https://github.com/papaonlegs/moult/releases/download/v0.3.0/moult-0.3.0-macos-arm64.tar.gz"
    sha256 "a456a429606caa83df3446952f46664e20a9db6260e0face205e0cdf93d2e7e4"
  else
    url "https://github.com/papaonlegs/moult/releases/download/v0.3.0/moult-0.3.0-linux-x86_64.tar.gz"
    sha256 "85edbb49cb13d07144cd58dd05995c925e6018249feb95920832464feaeb05d1"
  end
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install "moult"
    generate_completions_from_executable(bin/"moult", "completions")
  end

  def caveats
    text = "Run `moult setup` to set up your agent."
    text += <<~EOS if OS.linux?

      After each `brew upgrade` of Moult, run `moult setup` for your agent again:
      the settings name the folder of this version, which Homebrew removes then.
      For Claude Code, also run the two `claude mcp` commands that
      `moult setup claude --undo` and `moult setup claude` end with.
    EOS
    text += <<~EOS if OS.mac?

      The program for Macs is experimental. It is made by xymoxy's fork of Rattle,
      and the proofs cover less there:
        https://github.com/papaonlegs/moult/blob/main/docs/proofs.md#the-program-for-macs
    EOS
    text
  end

  test do
    assert_equal "moult #{version}", shell_output("#{bin}/moult --version").strip
    system bin/"moult", "selftest"
  end
end
