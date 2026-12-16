class Jab < Formula
  desc "Command line of jabzip: make and open .jab archives"
  homepage "https://jabzip.roboteam.es"
  license :cannot_represent

  on_macos do
    url "https://jabzip.roboteam.es/downloads/0.2.2/jab-macos-universal.tar.gz"
    sha256 "d998ad85c2659155ae32f0c6892d68e29e24429b2892f3cd0e20501eb7427b4d"
  end

  on_linux do
    on_intel do
      url "https://jabzip.roboteam.es/downloads/0.2.2/jab-linux-x64.tar.gz"
      sha256 "46b6cf317222917f0c84ea908e1bfbd2cb7551ac68b75d31ff475dbab2ba7cf9"
    end
  end

  def install
    bin.install "jab"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jab --version")
  end
end
