class Jab < Formula
  desc "Command line of jabzip: make and open .jab archives"
  homepage "https://jabzip.roboteam.es"
  license :cannot_represent

  on_macos do
    url "https://jabzip.roboteam.es/downloads/0.2.0/jab-macos-universal.tar.gz"
    sha256 "aada408f341658d61eb41bb020f451c2e331df3d4a838082f1ddd54084e1241b"
  end

  on_linux do
    on_intel do
      url "https://jabzip.roboteam.es/downloads/0.2.0/jab-linux-x64.tar.gz"
      sha256 "d0986fc8d108b28a4c53ddf964773f8e4e0cc8c4bf13532d08ffb582d35a6f15"
    end
  end

  def install
    bin.install "jab"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jab --version")
  end
end
