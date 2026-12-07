class Jab < Formula
  desc "Command line of jabzip: make and open .jab archives"
  homepage "https://jabzip.roboteam.es"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    url "https://jabzip.roboteam.es/downloads/0.1.0/jab-macos-universal.tar.gz"
    sha256 "4ab9f58a98278db83b09df03be97e28bb3f6af68bec6e31cd969d1fd52913e8b"
  end

  on_linux do
    on_intel do
      url "https://jabzip.roboteam.es/downloads/0.1.0/jab-linux-x64.tar.gz"
      sha256 "5a59331720e3e6b2cfbadd77ad594a4fa8b732578d9145699379bf475f21c56c"
    end
  end

  def install
    bin.install "jab"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jab --version")
  end
end
