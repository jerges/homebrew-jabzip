class Jab < Formula
  desc "Command line of jabzip: make and open .jab archives"
  homepage "https://jabzip.roboteam.es"
  license :cannot_represent

  on_macos do
    url "https://jabzip.roboteam.es/downloads/0.5.0/jab-macos-universal.tar.gz"
    sha256 "23e9eb4d685e016d63493b69f674ce54e468e48122211f8451fb5ada0f8cdc54"
  end

  on_linux do
    on_intel do
      url "https://jabzip.roboteam.es/downloads/0.5.0/jab-linux-x64.tar.gz"
      sha256 "b3ae9b8b2500426d64e52bb0c5fe261c707666d64da65a3a60c13dfa7381815d"
    end
  end

  def install
    bin.install "jab"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jab --version")
  end
end
