class Stashbase < Formula
  desc "The official Stashbase CLI"
  homepage "https://stashbase.dev"
  version "0.33.0"

  on_macos do
    on_arm do
      url "https://github.com/stashbase/cli/releases/download/v0.33.0/stashbase-0.33.0-aarch64-apple-darwin.tar.gz"
      sha256 "af48e38c7bd6829490781b75b2e8522130326ff2b4fc9da0ee2a5a7be3a607d8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/stashbase/cli/releases/download/v0.33.0/stashbase-0.33.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "48aed10ed5155c4012a18626a20d845a8d7b894f41b7ae8ec8f85d37d137d488"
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
