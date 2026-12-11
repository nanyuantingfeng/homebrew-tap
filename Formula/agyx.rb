class Agyx < Formula
  desc "Native Tern terminal frontend for the official Antigravity CLI over ACP"
  homepage "https://github.com/nanyuantingfeng/tern-agy"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v#{version}/agyx-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_ARM64_SHA256"
    else
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v#{version}/agyx-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_X86_64_SHA256"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v#{version}/agyx-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "REPLACE_WITH_LINUX_ARM64_SHA256"
    else
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v#{version}/agyx-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "REPLACE_WITH_LINUX_X86_64_SHA256"
    end
  end

  def install
    bin.install "agyx"
  end

  def caveats
    <<~EOS
      agyx requires the official Antigravity CLI (`agy`) on your PATH.
      Sign in once and verify your setup:
        agy acp --login
        agyx --doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agyx --version")
  end
end