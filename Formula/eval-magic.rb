class EvalMagic < Formula
  desc "One-stop CLI for running skill evals — measure whether an agent skill actually shifts behavior."
  homepage "https://github.com/slowdini/eval-magic"
  version "0.12.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/slowdini/eval-magic/releases/download/v0.12.0/eval-magic-aarch64-apple-darwin.tar.xz"
      sha256 "2be190b3231bea966fc73f93a3598932e0b15766d6359cad2a241633f9871c5f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slowdini/eval-magic/releases/download/v0.12.0/eval-magic-x86_64-apple-darwin.tar.xz"
      sha256 "43f7bdc8071e09e02dab2ad45dc74d848c92ad2256f6c07084253e962df11189"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/slowdini/eval-magic/releases/download/v0.12.0/eval-magic-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f26c2a051eaf16a0163cc4343552af7d1be3569bfeb44e5f3106d539d562ca8d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/slowdini/eval-magic/releases/download/v0.12.0/eval-magic-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "463465e7713bdd47815cf25fce57c4b6daa8b928d61a6b74f58bfa28585c14f7"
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
