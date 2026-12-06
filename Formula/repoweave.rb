class Repoweave < Formula
  desc "A cross-repo workspace manager"
  homepage "https://cwalv.github.io/repoweave/"
  version "0.28.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cwalv/repoweave/releases/download/v0.28.0/repoweave-aarch64-apple-darwin.tar.xz"
      sha256 "090c5d4dfb14d5b1f0c75f40a36cbd0840e9bfcccd72b897090e48c28845696f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cwalv/repoweave/releases/download/v0.28.0/repoweave-x86_64-apple-darwin.tar.xz"
      sha256 "ba34d68c5906a5c8189fe49022d5dbbc7cd97ba0d5fa09fe90fb5880fca1e2a1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cwalv/repoweave/releases/download/v0.28.0/repoweave-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9e1496bde06bdcc9f9b416ac27fff0bc20fa3958d684a5d3aa030e88e8e6925a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cwalv/repoweave/releases/download/v0.28.0/repoweave-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5585f8fcd43e068f51c3f5f62d58b24afda393489be19f60e5be3825e912cd43"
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
