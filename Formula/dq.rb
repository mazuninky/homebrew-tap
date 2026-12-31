class Dq < Formula
  desc "Agent-friendly Rust CLI for structured data + linter platform"
  homepage "https://github.com/mazuninky/dq"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.2/dq-2026.53.2-aarch64-apple-darwin.tar.gz"
      sha256 "e5149db6ca383e411b51ca87de104bc45fdf419e8898c4c40848ab8f385adb3e"
    end
    on_intel do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.2/dq-2026.53.2-x86_64-apple-darwin.tar.gz"
      sha256 "df5a8f5d3cfa1cf75b4a82604210f1739049775312dd2ede24f53e44c0ce58c8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.2/dq-2026.53.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "730c6b75086fab24eb4001fb4b90288a8ec898b3b96b2b89152bf34fa8d61d35"
    end
    on_arm do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.2/dq-2026.53.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c921c90bbae09c6de0ea51f1e2950989ddf74889d008dbd0388fd8936ab7014c"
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
