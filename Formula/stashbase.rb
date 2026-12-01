class Stashbase < Formula
  desc "The official Stashbase CLI"
  homepage "https://stashbase.dev"
  version "0.29.3"

  on_macos do
    on_arm do
      url "https://github.com/stashbase/cli/releases/download/v0.29.3/stashbase-0.29.3-aarch64-apple-darwin.tar.gz"
      sha256 "dad30bbdd8193a5130c6d517124d3f20d33030dd218ae833cd7bb1e6fe16bc46"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/stashbase/cli/releases/download/v0.29.3/stashbase-0.29.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f4e368d391b7998685ea42ba1698ab72c9459fdbe3b9a4ba4e635ba0adc8684e"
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
