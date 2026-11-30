class Stashbase < Formula
  desc "The official Stashbase CLI"
  homepage "https://stashbase.dev"
  version "0.29.1"

  on_macos do
    on_arm do
      url "https://github.com/stashbase/cli/releases/download/v0.29.1/stashbase-0.29.1-aarch64-apple-darwin.tar.gz"
      sha256 "e651c4eee46dc159f061adbafbde809caebf1dda3495a9027c9ae30df9cd94e2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/stashbase/cli/releases/download/v0.29.1/stashbase-0.29.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "085f23ef7e6fca444de76add1ddbdfe21dd851e8d4c9601cba07ea65bbe226b8"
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
