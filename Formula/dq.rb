class Dq < Formula
  desc "Agent-friendly Rust CLI for structured data + linter platform"
  homepage "https://github.com/mazuninky/dq"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.4/dq-2026.53.4-aarch64-apple-darwin.tar.gz"
      sha256 "fa049e7516d7612f67d81ea9b90d90a1864d40ad3a6a2ffa26b1c8db82d605b7"
    end
    on_intel do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.4/dq-2026.53.4-x86_64-apple-darwin.tar.gz"
      sha256 "344449eaebc1130619dd6344ffa3ca37028cec946cc6507730c6b3cc08f3bfed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.4/dq-2026.53.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf4507f6655aab72d283449976b1ee39b98f32a095bd239a7a5e3c88bbe5c0c1"
    end
    on_arm do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.4/dq-2026.53.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "91817a779a17136c2ee0c42d0ea8b4c4cc26c033dfe270a0b2da8909037fb479"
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
