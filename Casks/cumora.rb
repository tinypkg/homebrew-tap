cask "cumora" do
  version "0.18.12"
  on_arm do
    sha256 "031bc62943eb88932eaba299e43dc9b0a60c3dc36f89e3e0a34d9691297cc504"
    url "https://updates.cumora.ai/Cumora-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "3399d91341f3aeee8e62d03e2eb9c9cf733c8d0f3241bae1a8d5387ccaf91a75"
    url "https://updates.cumora.ai/Cumora-#{version}.dmg"
  end

  name "Cumora"
  desc "A workspace where AI teammates live, not visit"
  homepage "https://cumora.ai"

  livecheck do
    url "https://updates.cumora.ai/latest.yml"
    strategy :yaml
  end

  app "Cumora.app"

  zap trash: [
    "~/Library/Application Support/Cumora",
    "~/Library/Preferences/com.cumora.app.plist",
    "~/Library/Caches/Cumora",
    "~/Library/Saved Application State/com.cumora.app.savedState",
  ]
end
