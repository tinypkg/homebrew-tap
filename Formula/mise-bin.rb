class MiseBin < Formula
  desc "The front-end to your dev env (polyglot version manager)"
  homepage "https://mise.jdx.dev/"
  version "2026.12.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdx/mise/releases/download/v2026.12.13/mise-v2026.12.13-macos-arm64"
      sha256 "45bc384b304cfe832ad24f47f917073bc8d7d61ea60b1a60e8a4c2db1322a7f4"

      def install
        bin.install "mise-v2026.12.13-macos-arm64" => "mise"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/jdx/mise/releases/download/v2026.12.13/mise-v2026.12.13-macos-x64"
      sha256 "af1838994ed9a5cf96070ed9cae79fd97fd7f41765a0ab378ca362c500782a74"

      def install
        bin.install "mise-v2026.12.13-macos-x64" => "mise"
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
