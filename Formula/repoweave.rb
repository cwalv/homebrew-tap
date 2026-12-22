class Repoweave < Formula
  desc "A cross-repo workspace manager"
  homepage "https://cwalv.github.io/repoweave/"
  version "0.28.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cwalv/repoweave/releases/download/v0.28.1/repoweave-aarch64-apple-darwin.tar.xz"
      sha256 "7239c5c11b0ea19e8b44670bb67e6af30031e952ab361f7ad85a9cbcb8380e47"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cwalv/repoweave/releases/download/v0.28.1/repoweave-x86_64-apple-darwin.tar.xz"
      sha256 "1e5ef37b7dec2ac4732827e9e21fc70686915450585e377fe0871a4e512558fa"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cwalv/repoweave/releases/download/v0.28.1/repoweave-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "93d925be8e5314fc2cbfd9bba9d67c12e6406d9aded599b9c6f9684fb5dbcf2a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cwalv/repoweave/releases/download/v0.28.1/repoweave-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b064960d772b94aa9e81bc0186b88e389b668a274b6e2a19b0e763ae2b5f4065"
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
