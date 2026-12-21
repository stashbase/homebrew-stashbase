class Stashbase < Formula
  desc "The official Stashbase CLI"
  homepage "https://stashbase.dev"
  version "0.31.0"

  on_macos do
    on_arm do
      url "https://github.com/stashbase/cli/releases/download/v0.31.0/stashbase-0.31.0-aarch64-apple-darwin.tar.gz"
      sha256 "a55bcb2e667a96373db76bea13265f808fcec6a75398bcf1fcaabd62aeb44d61"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/stashbase/cli/releases/download/v0.31.0/stashbase-0.31.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1b7c49198b7571b788cecc3ce9681b698ec95bd038304f21c1b4ac7a44450745"
    end
  end

  def install
    bin.install "stashbase"

    # Install optional shell completions and manpage when shipped in the archive.
    bash_completion.install "completions/stashbase.bash" => "stashbase" if File.exist?("completions/stashbase.bash")
    zsh_completion.install "completions/stashbase.zsh" => "_stashbase" if File.exist?("completions/stashbase.zsh")
    fish_completion.install "completions/stashbase.fish" if File.exist?("completions/stashbase.fish")
    man1.install "manpages/stashbase.1.gz" if File.exist?("manpages/stashbase.1.gz")
  end
end
