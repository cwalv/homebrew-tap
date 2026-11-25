class Repoweave < Formula
  desc "A cross-repo workspace manager"
  homepage "https://cwalv.github.io/repoweave/"
  version "0.26.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cwalv/repoweave/releases/download/v0.26.1/repoweave-aarch64-apple-darwin.tar.xz"
      sha256 "e28fe18538ec3f703facb5860cf06655441f056ec5ad68b85666210ee77d0feb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cwalv/repoweave/releases/download/v0.26.1/repoweave-x86_64-apple-darwin.tar.xz"
      sha256 "c5812b4a87da647e0dbf6c3f316cf5d640672520d750e74d2b21e2546f3eb2f1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cwalv/repoweave/releases/download/v0.26.1/repoweave-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "837fb74d4de2ed7bf9c55f50755e44e81d9139347cc51ae2a653bb8920fe0e01"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cwalv/repoweave/releases/download/v0.26.1/repoweave-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4eea60e9e097336f9ffe51d4a676da5de4e017989fc4fe2a559395613eb74d2f"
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
