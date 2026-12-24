class Jab < Formula
  desc "Command line of jabzip: make and open .jab archives"
  homepage "https://jabzip.roboteam.es"
  license :cannot_represent

  on_macos do
    url "https://jabzip.roboteam.es/downloads/0.6.0/jab-macos-universal.tar.gz"
    sha256 "45874b7793034a6f28fdf4ef7930c18f4dbe3130dad39277b0a14a71ad19225b"
  end

  on_linux do
    on_intel do
      url "https://jabzip.roboteam.es/downloads/0.6.0/jab-linux-x64.tar.gz"
      sha256 "a8ef099b83e9720a7cf814f90620079d1f635a6abcd0cf955b36c459332c5155"
    end
  end

  def install
    bin.install "jab"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jab --version")
  end
end
