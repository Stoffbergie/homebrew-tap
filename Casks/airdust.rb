cask "airdust" do
  version "0.2.0"
  sha256 "4fb181bb0e8ff77e530a1b4cd1bc589c42a49bc466533b36b479ef9bba9258f5"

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
