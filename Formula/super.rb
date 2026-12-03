class Super < Formula
  desc "super: a fast, minimal terminal coding agent"
  homepage "https://github.com/chwzr/super"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/chwzr/super/releases/download/v0.1.0/super-aarch64-apple-darwin.tar.gz"
      sha256 "40ac71b41b808ae6ce9363be2275d97abbf0b5935f744d397f541325aa709dde"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chwzr/super/releases/download/v0.1.0/super-x86_64-apple-darwin.tar.gz"
      sha256 "e6c1b2fe5dab135d8177f154bffef1a75c5b26c5a89e0f45470013968ad1b31b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/chwzr/super/releases/download/v0.1.0/super-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4db17ce97b5b00e63ed60eacec87deaabc6311a2547ccf3b52f5898b71744686"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chwzr/super/releases/download/v0.1.0/super-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eed612001e5f9229e6b7dadd0a9faf511dd87b405aad561b34ae5fdf9f3d6c73"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-pc-windows-gnu": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
      bin.install "super"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "super"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "super"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "super"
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
