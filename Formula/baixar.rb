class Baixar < Formula
  desc "Native pure-Rust system tray download manager (HTTP/HTTPS + BitTorrent)"
  homepage "https://github.com/nanyuantingfeng/baixar"
  version "0.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/baixar-v#{version}-macos-arm64.tar.gz"
      sha256 "3292e216cc3dc7347f42335e084b42b9a0cbff51518b233064f92482002a4d77"
    end

    on_intel do
      url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/baixar-v#{version}-macos-x86_64.tar.gz"
      sha256 "c7592300a578765eb25407d952622988e6be23868d40e191d17b974b8c6c7d97"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/baixar-v#{version}-linux-x86_64.tar.gz"
      sha256 "c5e0cd7ecaa6ac2a8fb6859a35e9eeacef76c8e7dba975df87910c29c948087e"
    end
  end

  def install
    bin.install "baixar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baixar --version")
  end
end
