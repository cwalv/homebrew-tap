class Repoweave < Formula
  desc "A cross-repo workspace manager"
  homepage "https://cwalv.github.io/repoweave/"
  version "0.28.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cwalv/repoweave/releases/download/v0.28.3/repoweave-aarch64-apple-darwin.tar.xz"
      sha256 "1a4ddec01ca28542f696207f5fc7775dd9cc458df1ee2cbb5c77dfb86734b111"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cwalv/repoweave/releases/download/v0.28.3/repoweave-x86_64-apple-darwin.tar.xz"
      sha256 "cc2c5f2f47c9c8bd004be19a5d1e770dbdd43f95d89f42d7c6a311d6deb49cad"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cwalv/repoweave/releases/download/v0.28.3/repoweave-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "40247158fb666fe7b3d256a896467d7c0e1ea6f673a4bd54770f4f3a2f53913b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cwalv/repoweave/releases/download/v0.28.3/repoweave-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "85feb6396819e11cc0c9a3d12c8ad2b56a4aeedbd352c1dd7919e218e68bba6e"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "rwv", "rwv-each"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "rwv", "rwv-each"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "rwv", "rwv-each"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rwv", "rwv-each"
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
