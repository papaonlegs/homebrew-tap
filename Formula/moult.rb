class Moult < Formula
  desc "Notes shared by agents on one machine"
  homepage "https://github.com/papaonlegs/moult"
  if OS.mac?
    url "https://github.com/papaonlegs/moult/releases/download/v0.4.1/moult-0.4.1-macos-arm64.tar.gz"
    sha256 "083fa9e390d1b667655725df24dbb82948d5851547348075dd3b3369d5928ca6"
  else
    url "https://github.com/papaonlegs/moult/releases/download/v0.4.1/moult-0.4.1-linux-x86_64.tar.gz"
    sha256 "0161a92b5dd06793aea936c4039a4df2e52eba61605b73153201d9e8bcf679fd"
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

      If you ran `moult setup` with 0.3.0 from Homebrew, run it once more: the
      settings name a folder that Homebrew deletes. For Claude Code, also do
        claude mcp remove --scope user moult
      and then the `claude mcp add` that `moult setup claude` ends with.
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
