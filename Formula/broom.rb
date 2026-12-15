class Broom < Formula
  desc "Fast, honest disk-space tool for macOS (CLI)"
  homepage "https://github.com/nanyuantingfeng/broom"
  url "https://github.com/nanyuantingfeng/broom/releases/download/v0.0.3/broom-0.0.3-macos.zip"
  version "0.0.3"
  sha256 "b57cf8ccbceec30742c92123f5c18492f9b7716b54abb763d7dc6c400d9980b1"
  license "MIT"

  depends_on :macos

  def install
    bin.install "broom"
  end

  test do
    assert_match "broom", shell_output("#{bin}/broom --help")
  end
end
