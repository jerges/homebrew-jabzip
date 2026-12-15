class Jab < Formula
  desc "Command line of jabzip: make and open .jab archives"
  homepage "https://jabzip.roboteam.es"
  license :cannot_represent

  on_macos do
    url "https://jabzip.roboteam.es/downloads/0.2.1/jab-macos-universal.tar.gz"
    sha256 "6a9174779d5aba7e0463598649e9b4ba6e8f8f97e21e273a28917e80c19f6b41"
  end

  on_linux do
    on_intel do
      url "https://jabzip.roboteam.es/downloads/0.2.1/jab-linux-x64.tar.gz"
      sha256 "2820454cf827c7ece5ba42bd3907dcf10be21addc2eaf9e06526fb9afe9893a2"
    end
  end

  def install
    bin.install "jab"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jab --version")
  end
end
