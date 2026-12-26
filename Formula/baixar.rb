class Baixar < Formula
  desc "Native pure-Rust system tray download manager (HTTP/HTTPS + BitTorrent)"
  homepage "https://github.com/nanyuantingfeng/baixar"
  version "0.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/baixar-v#{version}-macos-arm64.tar.gz"
      sha256 "ff845bf1f7c7a621465a721eb1c0b4b524fa519136b07b33390b5ecaf1a25fd6"
    end

    on_intel do
      url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/baixar-v#{version}-macos-x86_64.tar.gz"
      sha256 "e9020794f5ad98b4fe630d69c4c47b7ce64872cefcffbaa423972d5807840d0c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/baixar-v#{version}-linux-x86_64.tar.gz"
      sha256 "5984aee19dafd9f6a074f68014cb3cef53f31f777b288b4715d8df6e4b1c4fa8"
    end
  end

  def install
    bin.install "baixar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baixar --version")
  end
end
