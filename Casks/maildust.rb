cask "maildust" do
  version "0.3.4"
  sha256 "4e2891deec1da9941af11df8f5583accf919e4eb1403d265f3b1b97162e999eb"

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
