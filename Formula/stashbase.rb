class Stashbase < Formula
  desc "The official Stashbase CLI"
  homepage "https://stashbase.dev"
  version "0.29.2"

  on_macos do
    on_arm do
      url "https://github.com/stashbase/cli/releases/download/v0.29.2/stashbase-0.29.2-aarch64-apple-darwin.tar.gz"
      sha256 "1dd3d206cfa058cb4820d71a1c2cec69c32f4938d3528450df40cbc2f1e71c13"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/stashbase/cli/releases/download/v0.29.2/stashbase-0.29.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b78b4c982bc0f769c3958a7388bbb39ac2a893dfa6952a600b749674dcc8b9cf"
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
