cask "maildust-cli" do
  version "0.3.4"
  sha256 "91d16396b7e116df576b489e2bd49595e3fc80606181211e5452de2b0f3ddd8d"

  url "https://github.com/Stoffbergie/maildust/releases/download/v#{version}/maildust-cli-arm64.tar.gz"
  name "Maildust CLI"
  desc "Standalone CLI and MCP server for Apple Mail via Maildust Helper"
  homepage "https://maildust.stoff.dev/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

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
