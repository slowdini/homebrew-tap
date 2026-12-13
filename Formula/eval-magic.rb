class EvalMagic < Formula
  desc "One-stop CLI for running skill evals — measure whether an agent skill actually shifts behavior."
  homepage "https://github.com/slowdini/eval-magic"
  version "0.13.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/slowdini/eval-magic/releases/download/v0.13.0/eval-magic-aarch64-apple-darwin.tar.xz"
      sha256 "d8a47343bcde86e3c7bd73abcb6b047dc96dcf61a2edd621de3239746be0816b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slowdini/eval-magic/releases/download/v0.13.0/eval-magic-x86_64-apple-darwin.tar.xz"
      sha256 "6194a94227b84521f741e5eb39e691401809e03953219bb05a5faad3394cc34c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/slowdini/eval-magic/releases/download/v0.13.0/eval-magic-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "edb69f52c14c04b206a42911906756d0bef304bfe385bc825f08f645f1f28c5c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slowdini/eval-magic/releases/download/v0.13.0/eval-magic-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "230619f39fc88ba1e09893072c203e9f76179a8ff2eaf3c1349a73fb12dd1266"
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
      bin.install "eval-magic"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "eval-magic"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "eval-magic"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "eval-magic"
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
