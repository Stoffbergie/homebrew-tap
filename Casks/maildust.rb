cask "maildust" do
  version "0.3.0"
  sha256 "e7f11b6b3dfed58ae12ddfab734224bd9258da292644738808ce91624d93eb2d"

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
    "~/Library/Preferences/app.mailbridge.desktop.plist",
    "~/Library/Saved Application State/app.mailbridge.desktop.savedState",
  ]
end
