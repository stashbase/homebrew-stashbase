class Stashbase < Formula
  desc "The official Stashbase CLI"
  homepage "https://stashbase.dev"
  version "0.30.0"

  on_macos do
    on_arm do
      url "https://github.com/stashbase/cli/releases/download/v0.30.0/stashbase-0.30.0-aarch64-apple-darwin.tar.gz"
      sha256 "abace4edf397bdc709a37e0456f2e814bbc8ee1dab6fdd1b3280ad7e33b70703"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/stashbase/cli/releases/download/v0.30.0/stashbase-0.30.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e45c6d8e66ed6163c1ba9510b99b21951672271bf0c4e4d1b3caac4a15f4487f"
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
