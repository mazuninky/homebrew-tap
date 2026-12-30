class Dq < Formula
  desc "Agent-friendly Rust CLI for structured data + linter platform"
  homepage "https://github.com/mazuninky/dq"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.1/dq-2026.53.1-aarch64-apple-darwin.tar.gz"
      sha256 "2ff86a2e56a5a1ca99e7bb1e7518a981c7e89838bcd31716d5ac4a755b59941b"
    end
    on_intel do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.1/dq-2026.53.1-x86_64-apple-darwin.tar.gz"
      sha256 "8db238fb43237d8c984ef48befdea2fc2e94507c76b95d814f841b43d403dcbc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.1/dq-2026.53.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3128ed3b9d51ced2aa3a50ea222e9c6ec9012385a1a8990a7b61ab1237498124"
    end
    on_arm do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.1/dq-2026.53.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43b1ec07b74925b353b88ab2260828fad3a05a0103fe0ec687c4e0c5e526b0fd"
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
