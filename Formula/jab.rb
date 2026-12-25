class Jab < Formula
  desc "Command line of jabzip: make and open .jab archives"
  homepage "https://jabzip.roboteam.es"
  license :cannot_represent

  on_macos do
    url "https://jabzip.roboteam.es/downloads/0.7.0/jab-macos-universal.tar.gz"
    sha256 "7fba3b6c71103e9905940a596af42652e7ad7259ea0fa317a61d481cbc10896e"
  end

  on_linux do
    on_intel do
      url "https://jabzip.roboteam.es/downloads/0.7.0/jab-linux-x64.tar.gz"
      sha256 "da2292ac70362ee782b9721f002a58459b058321abbeebf3de1d601253d78a43"
    end
  end

  def install
    bin.install "jab"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jab --version")
  end
end
