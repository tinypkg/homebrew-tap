class Snout < Formula
  desc "Rime input method initialization and update tool - supports Wanxiang/Wusong/Baishuang/Bohe schemes"
  homepage "https://github.com/ca-x/snout"
  version "0.6.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ca-x/snout/releases/download/v0.6.2/snout-v0.6.2-macos-aarch64"
      sha256 "670ec8fbec0cbd184656f7884a13a4c64088ce146b8f80fba961a400fc08efad"

      def install
        bin.install "snout-v0.6.2-macos-aarch64" => "snout"
      end
    end
    if Hardware::CPU.intel?
      url "https://github.com/ca-x/snout/releases/download/v0.6.2/snout-v0.6.2-macos-x86_64"
      sha256 "d60416ed29287947fd2afb51d9814723876a466d6eb8d142e32274fa007816b9"

      def install
        bin.install "snout-v0.6.2-macos-x86_64" => "snout"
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