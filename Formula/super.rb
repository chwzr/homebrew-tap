class Super < Formula
  desc "super: a fast, minimal terminal coding agent"
  homepage "https://github.com/chwzr/super"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/chwzr/super/releases/download/v0.1.1/super-aarch64-apple-darwin.tar.gz"
      sha256 "36b96edcda4bbd26b25f810a495eb357bb9da9b456c72116f46d0e17128606bf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chwzr/super/releases/download/v0.1.1/super-x86_64-apple-darwin.tar.gz"
      sha256 "1071cd9a5127055bc6999e4aa17a0b128f0c8e7579b9651c4420d6e4dbc84b5b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/chwzr/super/releases/download/v0.1.1/super-aarch64-unknown-linux-musl.tar.gz"
      sha256 "34a316648c664c66c63313608f199a382b0c3c2ca3b090f2e0e619e08fcea8ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/chwzr/super/releases/download/v0.1.1/super-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63857b9443bca1aa5c5744ae4d764fe9f39ec6abdf924f91b3c632b3b1498c43"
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
