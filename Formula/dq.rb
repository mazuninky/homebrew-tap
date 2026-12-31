class Dq < Formula
  desc "Agent-friendly Rust CLI for structured data + linter platform"
  homepage "https://github.com/mazuninky/dq"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.3/dq-2026.53.3-aarch64-apple-darwin.tar.gz"
      sha256 "2679f682b8d0fe38d5ebef4ee305ea7c0b10ee46cf6397607408263bc0171502"
    end
    on_intel do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.3/dq-2026.53.3-x86_64-apple-darwin.tar.gz"
      sha256 "675ab51ff1cc831ecd71a0d6bf785cb2f9534afb20791027989c7a4df76c83cc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.3/dq-2026.53.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec175c3b3804dea2fa4226174be41569a95311b9033612f0f3d5abcb28129f49"
    end
    on_arm do
      url "https://github.com/mazuninky/dq/releases/download/v2026.53.3/dq-2026.53.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1169ecdd67122ca0bec8f8f72af0f859f3a3714e0a9be341b483d00e028505c6"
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
