class Broom < Formula
  desc "Fast, honest disk-space tool for macOS (CLI)"
  homepage "https://github.com/nanyuantingfeng/broom"
  url "https://github.com/nanyuantingfeng/broom/releases/download/v0.0.2/broom-0.0.2-macos.zip"
  version "0.0.2"
  sha256 "d9ea07d6987a39e48b94d6d5e59915183648975795235835a02131e079e40476"
  license "MIT"

  depends_on :macos

  def install
    bin.install "broom"
  end

  test do
    assert_match "broom", shell_output("#{bin}/broom --help")
  end
end
