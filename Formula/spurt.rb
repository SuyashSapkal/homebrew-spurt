class Spurt < Formula
  desc "Push-to-talk dictation powered by whisper.cpp"
  homepage "https://github.com/SuyashSapkal/spurt"
  version "2.4.0"
  license "BSD-2-Clause"

  on_macos do
    url "https://github.com/SuyashSapkal/spurt/releases/download/v2.4.0/spurt-macos.zip"
    sha256 "e53d52e7287c2d1edc7cfbb018ee348fee91f30aca7d22118eb64d40eb99a482"
  end

  on_linux do
    url "https://github.com/SuyashSapkal/spurt/releases/download/v2.4.0/spurt-linux.zip"
    sha256 "979292af67330a453fd7f6f31c8179fde924e40177dfa214a70e9c764355d0b9"
  end

  def install
    bin.install "spurt"
  end

  test do
    assert_match "spurt 2.4.0", shell_output("#{bin}/spurt --version")
  end
end
