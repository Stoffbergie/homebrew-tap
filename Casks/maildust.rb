cask "maildust" do
  version "0.3.1"
  sha256 "c73f2cdbbad6b4f6825bf4e166a50e013fad1823c9a97e201627c1ee6c814bd0"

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
