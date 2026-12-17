class Jab < Formula
  desc "Command line of jabzip: make and open .jab archives"
  homepage "https://jabzip.roboteam.es"
  license :cannot_represent

  on_macos do
    url "https://jabzip.roboteam.es/downloads/0.3.0/jab-macos-universal.tar.gz"
    sha256 "3663b5d29c7516fd904aa4c02c3c2783da45bbd5816c06b9c1f16ba81239cfac"
  end

  on_linux do
    on_intel do
      url "https://jabzip.roboteam.es/downloads/0.3.0/jab-linux-x64.tar.gz"
      sha256 "325166c2fb5c941578b93c29a85f26931ac6ef7d62e5c9f626bcb8b5cec106b5"
    end
  end

  def install
    bin.install "jab"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jab --version")
  end
end
