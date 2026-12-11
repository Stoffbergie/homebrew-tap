cask "maildust-cli" do
  version "0.3.1"
  sha256 "43551fc329b33cc8f7156a5ec69a6b135cfbcc90fa5e235d842e33dee18e6df2"

  url "https://github.com/Stoffbergie/maildust/releases/download/v#{version}/maildust-cli-arm64.tar.gz"
  name "Maildust CLI"
  desc "Standalone CLI and MCP server for Apple Mail via Maildust Helper"
  homepage "https://maildust.stoff.dev/"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Maildust Helper.app"
  binary "#{appdir}/Maildust Helper.app/Contents/Resources/cli/maildust"

  zap trash: [
    "~/.config/maildust",
  ]

  caveats <<~EOS
    Run `maildust init` to create a scoped token, then grant Full Disk Access
    to Maildust Helper.app in System Settings -> Privacy & Security -> Full Disk Access.
  EOS
end
