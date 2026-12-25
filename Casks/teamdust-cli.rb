cask "teamdust-cli" do
  version "2.1.1"
  sha256 "6bcd91c5c6769b335e8dfd2e31eb867fc89ed9ac2e1188763f0365f9f1cac275"

  url "https://github.com/Stoffbergie/teamdust/releases/download/v#{version}/teamdust-cli-arm64.tar.gz"
  name "Teamdust CLI"
  desc "Standalone CLI and MCP server for Microsoft Teams via Teamdust Helper"
  homepage "https://github.com/Stoffbergie/teamdust"

  conflicts_with cask: "teamdust"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Teamdust Helper.app"
  binary "#{appdir}/Teamdust Helper.app/Contents/Resources/cli/teamdust"

  zap trash: [
    "~/.config/teamdust",
  ]

  caveats <<~EOS
    Run `teamdust init` to create a scoped token, then run `teamdust doctor` to verify
    Microsoft Teams 2 session access on this Mac.
  EOS
end
