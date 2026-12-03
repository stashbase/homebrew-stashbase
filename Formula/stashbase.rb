class Stashbase < Formula
  desc "The official Stashbase CLI"
  homepage "https://stashbase.dev"
  version "0.29.4"

  on_macos do
    on_arm do
      url "https://github.com/stashbase/cli/releases/download/v0.29.4/stashbase-0.29.4-aarch64-apple-darwin.tar.gz"
      sha256 "74707e59337a8f4dec61cf7f878d0ba61b7046802b3eceef79aa8e95d81b953f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/stashbase/cli/releases/download/v0.29.4/stashbase-0.29.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "27cd143b5e10fac911f1d72871e402813c99800ce9f3d39c4b2ce9086ae83ce1"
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
