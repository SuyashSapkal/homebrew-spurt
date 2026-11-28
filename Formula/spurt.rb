class Spurt < Formula
  desc "Push-to-talk dictation powered by whisper.cpp"
  homepage "https://github.com/SuyashSapkal/spurt"
  version "2.4.1"
  license "BSD-2-Clause"

  on_macos do
    url "https://github.com/SuyashSapkal/spurt/releases/download/v2.4.1/spurt-macos.zip"
    sha256 "976394400e01819b8f982a6b0e5139ae4d321edccd0b0e8cade3eb53ae1cd28d"
  end

  on_linux do
    url "https://github.com/SuyashSapkal/spurt/releases/download/v2.4.1/spurt-linux.zip"
    sha256 "b9c6b48df1ab84b0f7dd941e1892199af1899c1a8dc290b679f1220a1f073e2d"
  end

  def install
    bin.install "spurt"
  end

  test do
    assert_match "spurt 2.4.1", shell_output("#{bin}/spurt --version")
  end
end
