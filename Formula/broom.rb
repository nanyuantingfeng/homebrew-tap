class Broom < Formula
  desc "Fast, honest disk-space tool for macOS (CLI)"
  homepage "https://github.com/nanyuantingfeng/broom"
  url "https://github.com/nanyuantingfeng/broom/releases/download/v0.0.4/broom-0.0.4-macos.zip"
  version "0.0.4"
  sha256 "56b9c3f98614a511599bfa53076f33dcc20d8a887678628ef1457448f5a4a425"
  license "MIT"

  depends_on :macos

  def install
    bin.install "broom"
  end

  test do
    assert_match "broom", shell_output("#{bin}/broom --help")
  end
end
