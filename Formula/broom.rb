class Broom < Formula
  desc "Fast, honest disk-space tool for macOS (CLI)"
  homepage "https://github.com/nanyuantingfeng/broom"
  url "https://github.com/nanyuantingfeng/broom/releases/download/v0.0.1/broom-0.0.1-macos.zip"
  version "0.0.1"
  sha256 "9d1edceb4725abf9c58119947b2d71b1efca38313c57d983e994368cd1b2cee3"
  license "MIT"

  depends_on :macos

  def install
    bin.install "broom"
  end

  test do
    assert_match "broom", shell_output("#{bin}/broom --help")
  end
end
