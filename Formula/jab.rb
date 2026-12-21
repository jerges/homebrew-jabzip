class Jab < Formula
  desc "Command line of jabzip: make and open .jab archives"
  homepage "https://jabzip.roboteam.es"
  license :cannot_represent

  on_macos do
    url "https://jabzip.roboteam.es/downloads/0.4.0/jab-macos-universal.tar.gz"
    sha256 "657ccd665f91b7b5bf7f1018e60ecdf0324ee8a230b86e37e3f06d284d2e1348"
  end

  on_linux do
    on_intel do
      url "https://jabzip.roboteam.es/downloads/0.4.0/jab-linux-x64.tar.gz"
      sha256 "1fdc78a6e29301319a52e7adde944ed4f2b77624cb2f989fef3d4e1501359ea4"
    end
  end

  def install
    bin.install "jab"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jab --version")
  end
end
