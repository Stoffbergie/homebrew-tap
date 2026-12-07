cask "record" do
  version "0.3.2"

  on_intel do
    sha256 "6251370743429d83326e78d4642f21695dd0b9f885806e024dc364f4cdab8d03"
    url "https://github.com/Stoffbergie/record/releases/download/v#{version}/Record_#{version}_x64.dmg"
  end
  on_arm do
    sha256 "127f2a462084322561b194d46bcd52fd9b8f6d2b26b42893a3108a8aa6ac7ada"
    url "https://github.com/Stoffbergie/record/releases/download/v#{version}/Record_#{version}_aarch64.dmg"
  end

  name "Record"
  desc "Track your apps and projects locally on macOS"
  homepage "https://github.com/Stoffbergie/record"

  app "Record.app"

  zap trash: [
    "~/Library/Application Support/dev.stoff.record",
  ]
end
