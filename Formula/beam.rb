class Beam < Formula
  desc "Share local servers through public HTTPS URLs"
  homepage "https://github.com/Stoffbergie/beam"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/beam/releases/download/v#{version}/beam-x86_64-apple-darwin.tar.gz"
      sha256 "16df98fd798961545397a118c1136a1c161d8bed1fd6a52f18aef72df09dc02b"
    end
    on_arm do
      url "https://github.com/Stoffbergie/beam/releases/download/v#{version}/beam-aarch64-apple-darwin.tar.gz"
      sha256 "66bff95493e39ab763ebd6454a5df44f2199c8e9107896d2829bfd29ead44f39"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/beam/releases/download/v#{version}/beam-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "17eb3591b32683b3532fe80168dcbcdddc1afde9a2e6537662731ba2dc238b67"
    end
    on_arm do
      url "https://github.com/Stoffbergie/beam/releases/download/v#{version}/beam-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "383f0ae5854bc1987b188ee18d9a1357900b2d02b647f4ed4504e58e35d6c6f3"
    end
  end

  def install
    bin.install "beam"
  end

  test do
    assert_match "beam", shell_output("#{bin}/beam --version")
  end
end
