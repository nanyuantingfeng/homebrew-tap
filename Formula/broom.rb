class Broom < Formula
  desc "Fast, honest disk-space tool for macOS (CLI)"
  homepage "https://github.com/nanyuantingfeng/broom"
  url "https://github.com/nanyuantingfeng/broom/releases/download/v0.0.5/broom-0.0.5-macos.zip"
  version "0.0.5"
  sha256 "98fe6eaa723217ad86d3b6b422dcb64a682ba8a61104e9a69edd25a9f4f1e35f"
  license "MIT"

  depends_on :macos

  def install
    bin.install "broom"
  end

  test do
    assert_match "broom", shell_output("#{bin}/broom --help")
  end
end
