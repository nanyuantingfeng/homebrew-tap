class Baixar < Formula
  desc "Native pure-Rust system tray download manager (HTTP/HTTPS + BitTorrent)"
  homepage "https://github.com/nanyuantingfeng/baixar"
  version "0.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/baixar-v#{version}-macos-arm64.tar.gz"
      sha256 "a2ac6fb6eb9c5a322409c1bc6b5cb13b9a106dba4a5f42f6346309677aaa696b"
    end

    on_intel do
      url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/baixar-v#{version}-macos-x86_64.tar.gz"
      sha256 "8394bdfe49671804156fde796e64c3c9e20d5072a98ec6e986d0bc240edec6c7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/nanyuantingfeng/baixar/releases/download/v#{version}/baixar-v#{version}-linux-x86_64.tar.gz"
      sha256 "85c67d367a817ea332930d9b013dc5883e1efab3de5e28cb449a5275212237af"
    end
  end

  def install
    bin.install "baixar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baixar --version")
  end
end
