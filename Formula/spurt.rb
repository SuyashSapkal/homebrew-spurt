class Spurt < Formula
  desc "Push-to-talk dictation powered by whisper.cpp"
  homepage "https://github.com/SuyashSapkal/spurt"
  version "0.1.1"
  license "BSD-2-Clause"

  on_macos do
    url "https://github.com/SuyashSapkal/spurt/releases/download/v0.1.1/spurt-cli-macos.zip"
    sha256 "3f1a47289a6413c88c91123b1b810015edfdb478da36e505962813c633201b77"
  end

  on_linux do
    url "https://github.com/SuyashSapkal/spurt/releases/download/v0.1.1/spurt-cli-linux.zip"
    sha256 "e9c4a25de085ab97569f4544a0e7c7c29af71baca1d38f1c4aa61c1863537303"
  end

  def install
    bin.install "spurt-cli" => "spurt"
  end

  test do
    assert_match "spurt #{version}", shell_output("#{bin}/spurt --version")
  end
end
