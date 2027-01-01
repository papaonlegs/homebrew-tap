class Moult < Formula
  desc "Notes shared by AI agents, on one machine or several"
  homepage "https://github.com/papaonlegs/moult"
  if OS.mac?
    url "https://github.com/papaonlegs/moult/releases/download/v0.6.7/moult-0.6.7-macos-arm64.tar.gz"
    sha256 "62ed2c6d82a8265b247d9657ae18739857d50d333b3c4d3fae4c1af3d71daba4"
  else
    url "https://github.com/papaonlegs/moult/releases/download/v0.6.7/moult-0.6.7-linux-x86_64.tar.gz"
    sha256 "0454170d063f3d1879bc79b04ee88ffbc7125024e52b6b43773979cb1d40b26a"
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
