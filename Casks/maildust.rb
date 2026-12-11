cask "maildust" do
  version "0.3.5"
  sha256 "0155644cbd545cad8f23150a5217ca2e7542a5d53dfdf9cd0e4543ac7df139b5"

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
