cask "maildust" do
  version "0.2.10"
  sha256 "f393692d9d38b7a99f2b8d1f36f406e38ea0ae0a6890e48136d22912c063df91"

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
