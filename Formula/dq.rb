class Dq < Formula
  desc "Agent-friendly Rust CLI for structured data + linter platform"
  homepage "https://github.com/mazuninky/dq"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.5/dq-2026.53.5-aarch64-apple-darwin.tar.gz"
      sha256 "94bad671c0b4b81cff25a28f7541ca0cf1689a65d34b7199bd5374b077c6cfcb"
    end
    on_intel do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.5/dq-2026.53.5-x86_64-apple-darwin.tar.gz"
      sha256 "724cc721a0e5b0048a20e10a16b5837e1bad18b41d2798cfdb407c39fd5b1737"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.5/dq-2026.53.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ca616c1b7c9f67da9a044f3cf55b16f1d2016cf10790c695c4fdcbbb44417202"
    end
    on_arm do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.5/dq-2026.53.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3594275f77a0a6225fcd988c644a2a4de418bdb5e7cc6720aa0c00d75cebf0e8"
    end
  end

  def install
    bin.install "dq"
    man1.install Dir["man/*.1"]
    bash_completion.install "completions/dq.bash" => "dq"
    zsh_completion.install "completions/_dq"
    fish_completion.install "completions/dq.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dq --version")
  end
end
