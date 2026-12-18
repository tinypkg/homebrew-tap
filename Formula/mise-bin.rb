class MiseBin < Formula
  desc "The front-end to your dev env (polyglot version manager)"
  homepage "https://mise.jdx.dev/"
  version "2026.12.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdx/mise/releases/download/v2026.12.12/mise-v2026.12.12-macos-arm64"
      sha256 "e8f3262fecfbb5ce5f02f22741aab81c9cfbd133c6664b653dd57a3b7d9feb25"

      def install
        bin.install "mise-v2026.12.12-macos-arm64" => "mise"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/jdx/mise/releases/download/v2026.12.12/mise-v2026.12.12-macos-x64"
      sha256 "d986ca0ba4c3d0b3242b6b2eccd9ce7f88cef88f5a4264159c4b631d0f8096ab"

      def install
        bin.install "mise-v2026.12.12-macos-x64" => "mise"
      end
    end
  end

  def caveats
    <<~EOS
      mise has been installed!

      To get started, run:
        mise --version

      For shell integration, add to your shell profile:
        # For Bash
        echo 'eval "$(mise activate bash)"' >> ~/.bashrc

        # For Zsh
        echo 'eval "$(mise activate zsh)"' >> ~/.zshrc

        # For Fish
        echo 'mise activate fish | source' >> ~/.config/fish/config.fish

      Learn more at: https://mise.jdx.dev/
    EOS
  end

  test do
    system "#{bin}/mise", "--version"
  end
end
