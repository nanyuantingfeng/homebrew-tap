class Agyx < Formula
  desc "A native Tern frontend for the official Antigravity CLI over ACP"
  homepage "https://github.com/nanyuantingfeng/tern-agy#readme"
  version "1.0.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.2/agyx-aarch64-apple-darwin.tar.xz"
      sha256 "6411447f7bde623c9c50f399040df3ac5cdd57730d566704a9524ed3bfbd14c4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.2/agyx-x86_64-apple-darwin.tar.xz"
      sha256 "d4545d26b27b4c35ddd7c039aa2161d7584e06a6562d3e9a4beda4290a627b2d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.2/agyx-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3f116e88ddc167287c370b05181b3ba29d0c8fe6e1eef4e5d563aba160e647df"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nanyuantingfeng/tern-agy/releases/download/v1.0.2/agyx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fc70c56963d0864317eea72fdc4a51c6b70f16d168f9644569112a2d50ab39dc"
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
