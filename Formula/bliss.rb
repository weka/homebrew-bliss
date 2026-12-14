class Bliss < Formula
  desc "Command-line tool for managing K3s infrastructure"
  homepage "https://github.com/weka/bliss"
  version "2.46.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://weka.github.io/bliss/releases/bliss_2.46.0_darwin_arm64.tar.gz"
      sha256 "76782140119a10c9b5c7c89c62edf1b8b1688f4184738a45be57757d728f2ab7"
    end
    on_intel do
      url "https://weka.github.io/bliss/releases/bliss_2.46.0_darwin_amd64.tar.gz"
      sha256 "10de7e0ebe143ab89788d904517ad93340e6c375853a413278dfa55578d59645"
    end
  end

  def install
    bin.install "bliss"
  end

  test do
    system "#{bin}/bliss", "--version"
  end
end
