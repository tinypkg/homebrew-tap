class MiseBin < Formula
  desc "The front-end to your dev env (polyglot version manager)"
  homepage "https://mise.jdx.dev/"
  version "2027.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jdx/mise/releases/download/v2027.1.0/mise-v2027.1.0-macos-arm64"
      sha256 "e6523254a94814f3e50a07915ba7ce2aa20b8d4c86eaf48ee78b107067f97e00"

      def install
        bin.install "mise-v2027.1.0-macos-arm64" => "mise"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/jdx/mise/releases/download/v2027.1.0/mise-v2027.1.0-macos-x64"
      sha256 "b1820357da7029d5eb5018bf5c7532e4d46903d4202f0d2227cad1b8ac55ae1e"

      def install
        bin.install "mise-v2027.1.0-macos-x64" => "mise"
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
