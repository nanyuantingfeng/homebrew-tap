class Agyx < Formula
  desc "A native Tern frontend for the official Antigravity CLI over ACP"
  homepage "https://github.com/nanyuantingfeng/tern-agy#readme"
  version "1.0.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.4/agyx-aarch64-apple-darwin.tar.xz"
      sha256 "4ba17afd73b0175c0d2299c32d0a7f107c441d87e73bab37c0df60db1773ec1d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.4/agyx-x86_64-apple-darwin.tar.xz"
      sha256 "fafb78b94f83b0868cde5d5fe438f05edf8d719817cb0b2f3a1eadd771e6ac6e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.4/agyx-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "64b9d463044c15eae18f3ccd5b74f389052ab244bdef9e8a3ae627447270ad80"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.4/agyx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "98449d3110a5d1d9bf8624501b9295422c224fa0c6a5293a86edb3bceaf6f976"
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
