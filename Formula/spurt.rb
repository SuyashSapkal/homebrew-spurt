class Spurt < Formula
  desc "Push-to-talk dictation powered by whisper.cpp"
  homepage "https://github.com/SuyashSapkal/spurt"
  version "2.3.2"
  license "BSD-2-Clause"

  on_macos do
    url "https://github.com/SuyashSapkal/spurt/releases/download/v2.3.2/spurt-macos.zip"
    sha256 "d8df7e7facad61d456254b3bfa0d2b8dcbde3e8a8cb481cf48e1e660cbd0a2c8"
  end

  on_linux do
    url "https://github.com/SuyashSapkal/spurt/releases/download/v2.3.2/spurt-linux.zip"
    sha256 "233b5e397cfb61083e145fe4cda7f472d37050a1de9c32969834d06f8246dd65"
  end

  def install
    bin.install "spurt"
  end

  test do
    assert_match "spurt 2.3.2", shell_output("#{bin}/spurt --version")
  end
end
