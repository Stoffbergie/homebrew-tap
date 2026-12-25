cask "teamdust" do
  version "2.1.1"
  sha256 "5c611918f8bcbbe1c1c5dc4148d2d0062b0b26ccab844362ea1ca02007f28a2c"

  url "https://github.com/Stoffbergie/teamdust/releases/download/v#{version}/Teamdust-arm64.dmg"
  name "Teamdust"
  desc "Fast, keyboard-first Microsoft Teams desktop client for macOS"
  homepage "https://github.com/Stoffbergie/teamdust"

  auto_updates true
  conflicts_with cask: "teamdust-cli"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Teamdust.app"
  binary "#{appdir}/Teamdust.app/Contents/Resources/cli/teamdust"

  zap trash: [
    "~/Library/Application Support/Teamdust",
    "~/Library/Caches/Teamdust",
    "~/Library/Caches/teamdust-updater",
    "~/Library/Logs/Teamdust",
    "~/Library/Preferences/dev.stoff.teamdust.plist",
    "~/Library/Saved Application State/dev.stoff.teamdust.savedState",
  ]
end
