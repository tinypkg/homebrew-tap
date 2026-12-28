class Snout < Formula
  desc "Rime input method initialization and update tool - supports Wanxiang/Wusong/Baishuang/Bohe schemes"
  homepage "https://github.com/ca-x/snout"
  version "0.8.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ca-x/snout/releases/download/v0.8.1/snout-v0.8.1-macos-aarch64"
      sha256 "f4ccbbc2764539b3f1e58214eb9a86fe9524d0c36252c360c17a5e3b710dcec6"

      def install
        bin.install "snout-v0.8.1-macos-aarch64" => "snout"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/ca-x/snout/releases/download/v0.8.1/snout-v0.8.1-macos-x86_64"
      sha256 "ab3fb37b416130abcfe5d4078745fdc8be696cc40727da1fc539f50017d9c09c"

      def install
        bin.install "snout-v0.8.1-macos-x86_64" => "snout"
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