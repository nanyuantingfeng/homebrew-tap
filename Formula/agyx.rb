class Agyx < Formula
  desc "A native Tern frontend for the official Antigravity CLI over ACP"
  homepage "https://github.com/nanyuantingfeng/tern-agy#readme"
  version "1.0.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.3/agyx-aarch64-apple-darwin.tar.xz"
      sha256 "6b1a07033b3e4032ee8a9fcf5c088d7af8234a288b422a336b18395d53610714"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.3/agyx-x86_64-apple-darwin.tar.xz"
      sha256 "893c706cf2298138fdeb37b72137779177744485e526f2e7023c074bf5dedf8f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.3/agyx-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a5b98757cb5616e7749153f2d51f9c92024f99339f342d71a46c548061bc87bb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.3/agyx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d7ec3ef01e1930b1bc969f9b6fe287c695668c1ec3312cbd91508c2181e82846"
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
