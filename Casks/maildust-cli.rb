cask "maildust-cli" do
  version "0.2.10"
  sha256 "63ccc9d6671073913128f725843d7e0ae9f085ade8f4e9ef80848d8efcb4da03"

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
