class Snout < Formula
  desc "Rime input method initialization and update tool - supports Wanxiang/Wusong/Baishuang/Bohe schemes"
  homepage "https://github.com/ca-x/snout"
  version "0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ca-x/snout/releases/download/v0.6.1/snout-v0.6.1-macos-aarch64"
      sha256 "6833fcc99bcf9c208cc6b91b6b4e5d0b88802c30942f24266fbe53f2c88475a9"

      def install
        bin.install "snout-v0.6.1-macos-aarch64" => "snout"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/ca-x/snout/releases/download/v0.6.1/snout-v0.6.1-macos-x86_64"
      sha256 "8de76325ba459e00dda47b3cbb14f01873d5f8a1ad8a2b43209cc063a2c01013"

      def install
        bin.install "snout-v0.6.1-macos-x86_64" => "snout"
      end
    end
  end

  def caveats
    <<~EOS
      snout has been installed!
      Run 'snout --help' to get started.

      Supported Rime schemes:
      - Wanxiang (万象)
      - Wusong (雾凇)
      - Baishuang (白霜)
      - Bohe (薄荷)
    EOS
  end

  test do
    system "#{bin}/snout", "--version"
  end
end