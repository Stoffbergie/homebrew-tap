cask "maildust" do
  version "0.3.3"
  sha256 "08eeb14cff422de7ae5aa14470ff05b842ac3a502d5b6a9ad0c9208961504730"

  url "https://github.com/Stoffbergie/maildust/releases/download/v#{version}/Maildust-arm64.dmg"
  name "Maildust"
  desc "Fast local email client built on Apple Mail's store"
  homepage "https://maildust.stoff.dev/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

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
