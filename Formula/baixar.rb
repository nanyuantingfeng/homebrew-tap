class Baixar < Formula
  desc "Native pure-Rust system tray download manager (HTTP/HTTPS + BitTorrent)"
  homepage "https://github.com/nanyuantingfeng/baixar"
  version "0.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/baixar-v#{version}-macos-arm64.tar.gz"
      sha256 "035bcd7833a4bde6f3769c6f8a7aa519e1bc327bf4193dbc73905cdeb2c954f9"
    end

    on_intel do
      url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/baixar-v#{version}-macos-x86_64.tar.gz"
      sha256 "b52a404cf81fef28146a866f30b42fab6405674a0ac9f8ec42f2386cf0ee9142"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/baixar-v#{version}-linux-x86_64.tar.gz"
      sha256 "8b2e81eccb2bbf6d88b06840ee2ec44d278efc179650351186ac05ca66ff28a1"
    end
  end

  def install
    bin.install "baixar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baixar --version")
  end
end
