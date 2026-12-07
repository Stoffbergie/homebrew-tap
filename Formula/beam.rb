class Beam < Formula
  desc "Share local servers through public HTTPS URLs"
  homepage "https://github.com/Stoffbergie/beam"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/beam/releases/download/v#{version}/beam-x86_64-apple-darwin.tar.gz"
      sha256 "b1d523385d7bcc707481b41ddff03add1e5316bdc276183b5a08cd1849036dcc"
    end
    on_arm do
      url "https://github.com/Stoffbergie/beam/releases/download/v#{version}/beam-aarch64-apple-darwin.tar.gz"
      sha256 "745d1a495d14834478237474a563d3156ee3fac45aef10780e1bb77110373f07"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/beam/releases/download/v#{version}/beam-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac33366dd3e689677f9626c15eb11f26a726d606e65f660d3ea610ddfd058d53"
    end
    on_arm do
      url "https://github.com/Stoffbergie/beam/releases/download/v#{version}/beam-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d7adcb091661ab26e89428e9e5c6c376afb1d212f0140572e5947033b1dbcb5"
    end
  end

  def install
    bin.install "beam"
  end

  test do
    assert_match "beam", shell_output("#{bin}/beam --version")
  end
end
