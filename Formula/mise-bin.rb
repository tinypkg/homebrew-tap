class MiseBin < Formula
  desc "The front-end to your dev env (polyglot version manager)"
  homepage "https://mise.jdx.dev/"
  version "2026.12.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdx/mise/releases/download/v2026.12.11/mise-v2026.12.11-macos-arm64"
      sha256 "1251fabe19db077c9fc4caf247ddf70633d20860a2df6ebdcaed45c3d344b1e0"

      def install
        bin.install "mise-v2026.12.11-macos-arm64" => "mise"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/jdx/mise/releases/download/v2026.12.11/mise-v2026.12.11-macos-x64"
      sha256 "cc4769207496bc2830a20fa9aae25fc3812cacd6f6bb20f8a0d616f3f8c3e9c8"

      def install
        bin.install "mise-v2026.12.11-macos-x64" => "mise"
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
