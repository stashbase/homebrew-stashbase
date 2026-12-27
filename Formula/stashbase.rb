class Stashbase < Formula
  desc "The official Stashbase CLI"
  homepage "https://stashbase.dev"
  version "0.34.0"

  on_macos do
    on_arm do
      url "https://github.com/stashbase/cli/releases/download/v0.34.0/stashbase-0.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "888401aa53efc6bb90114a553d9f5e52d3dd55075d70797df04f3044f250b4fc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/stashbase/cli/releases/download/v0.34.0/stashbase-0.34.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a5bc77532c6d22abd2649d422bee1d19b5f18c6be8b05a1a7eb20a70c50cbe04"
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
