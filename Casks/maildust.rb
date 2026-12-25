cask "maildust" do
  version "0.3.6"
  sha256 "95a7996950ff3293c1a654bdeabf575cf596d3c5b4258064e523bc7c7a66bb20"

  url "https://github.com/Stoffbergie/maildust/releases/download/v#{version}/Maildust-arm64.dmg"
  name "Maildust"
  desc "Fast local email client built on Apple Mail's store"
  homepage "https://maildust.stoff.dev/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Maildust.app"

  zap trash: [
    "~/Library/Application Support/Maildust",
    "~/Library/Caches/Maildust",
    "~/Library/Caches/maildust-updater",
    "~/Library/Logs/Maildust",
    "~/Library/Preferences/dev.stoff.maildust.plist",
    "~/Library/Saved Application State/dev.stoff.maildust.savedState",
  ]
end
