class Agyx < Formula
  desc "A native Tern frontend for the official Antigravity CLI over ACP"
  homepage "https://github.com/nanyuantingfeng/tern-agy#readme"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.0/agyx-aarch64-apple-darwin.tar.xz"
      sha256 "82a42581fcf77ca9f1626dca8b880d092054e04d378d91aa86d2f949ea8ec878"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.0/agyx-x86_64-apple-darwin.tar.xz"
      sha256 "3af018aa4b54ba17b66b78d80ff34657654917ca8509b05a3133a9b7fababd3b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.0/agyx-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ae51d1488e2cb119a14c4d5f6f9d7165489e23055f85e86e5c760a4727090868"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.0/agyx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2014e218abe66ac40155d4027bb4fb80ffd54841563f35cec0c6303551347a21"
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
