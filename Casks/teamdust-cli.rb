cask "teamdust-cli" do
  version "2.1.0"
  sha256 "2203c9c676ad77f3c6a9c46e8c98e64dee859e2f9f9c7abc5a837dc175e4f00a"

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
