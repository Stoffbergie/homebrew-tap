cask "airdust" do
  version "0.1.1"
  sha256 "a43cf2a81ff72f97c5aeddaaaef4629906d59bf5f6bd2664ae474f18f9c9bdcd"

  url "https://github.com/Stoffbergie/airdust/releases/download/v#{version}/Airdust-arm64.dmg"
  name "Airdust"
  desc "Fast, local-first macOS mail, chat, and calendar client"
  homepage "https://airdust.stoff.dev/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Airdust.app"
  binary "#{appdir}/Airdust.app/Contents/Resources/cli/airdust"

  zap trash: [
    "~/Library/Application Support/Airdust",
    "~/Library/Caches/Airdust",
    "~/Library/Logs/Airdust",
    "~/Library/Preferences/dev.stoff.airdust.plist",
    "~/Library/Saved Application State/dev.stoff.airdust.savedState",
  ]
end
