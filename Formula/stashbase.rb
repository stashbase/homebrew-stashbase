class Stashbase < Formula
  desc "The official Stashbase CLI"
  homepage "https://stashbase.dev"
  version "0.35.0"

  on_macos do
    on_arm do
      url "https://github.com/stashbase/cli/releases/download/v0.35.0/stashbase-0.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "c345c93d657b65381d2409afdb97f5d84a22b77212579b35ccf3813a9594ef97"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/stashbase/cli/releases/download/v0.35.0/stashbase-0.35.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b864a3eb55a58987555b82d7dbcabbc02afee1027951ad79fdee21686080d04a"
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
