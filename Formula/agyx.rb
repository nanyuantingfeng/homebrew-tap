class Agyx < Formula
  desc "A native Tern frontend for the official Antigravity CLI over ACP"
  homepage "https://github.com/nanyuantingfeng/tern-agy#readme"
  version "1.0.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.5/agyx-aarch64-apple-darwin.tar.xz"
      sha256 "769badfa38ee22fce5bfba29bab4527a706401b98498579a0081172a6d21790d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.5/agyx-x86_64-apple-darwin.tar.xz"
      sha256 "0d51763de0bf7b422ceb555f4b367187866471ab2bf41ea73648411238e8b110"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.5/agyx-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "645b211fa396e5f41676c6a1afde8654dd0e2edbdc49d6d3d8a527c067330bff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.5/agyx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0cef2e348b07b5282ef98a8c4841f5aa9289c4377ef76edeac4e05c30bf4eb92"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "agyx"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "agyx"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "agyx"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "agyx"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
