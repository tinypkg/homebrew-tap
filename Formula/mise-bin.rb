class MiseBin < Formula
  desc "The front-end to your dev env (polyglot version manager)"
  homepage "https://mise.jdx.dev/"
  version "2026.12.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdx/mise/releases/download/v2026.12.20/mise-v2026.12.20-macos-arm64"
      sha256 "2182e6c19e9f812430e3e28f7e36c5b68e988c5313de5eaa6bcf37383a08d7f8"

      def install
        bin.install "mise-v2026.12.20-macos-arm64" => "mise"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/jdx/mise/releases/download/v2026.12.20/mise-v2026.12.20-macos-x64"
      sha256 "6b8ef072434eb56a7aa19c493f4d5ce85e4f741d92e70a4569741fff9b30f34c"

      def install
        bin.install "mise-v2026.12.20-macos-x64" => "mise"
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
