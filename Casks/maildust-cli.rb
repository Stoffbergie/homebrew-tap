cask "maildust-cli" do
  version "0.3.3"
  sha256 "6edc2e595663a61def7209cac0efeab92eade5ab05d2491d1f8771a5f07656ec"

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
