class Snout < Formula
  desc "Rime input method initialization and update tool - supports Wanxiang/Wusong/Baishuang/Bohe schemes"
  homepage "https://github.com/ca-x/snout"
  version "0.8.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ca-x/snout/releases/download/v0.8.2/snout-v0.8.2-macos-aarch64"
      sha256 "c5033732dfeaccf925c26bdfc0b5912fdee8a8fceec684a8465e77caaab889af"

      def install
        bin.install "snout-v0.8.2-macos-aarch64" => "snout"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/ca-x/snout/releases/download/v0.8.2/snout-v0.8.2-macos-x86_64"
      sha256 "5d48b2119d0fb90ab87d21e07bc3daf1a13fb0e7c66d01ea20d28c969738d55d"

      def install
        bin.install "snout-v0.8.2-macos-x86_64" => "snout"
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