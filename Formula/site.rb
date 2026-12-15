class Site < Formula
  desc "Deploy static files to a live URL in one command"
  homepage "https://github.com/Stoffbergie/site"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/site/releases/download/v#{version}/site-x86_64-apple-darwin.tar.gz"
      sha256 "19029dc6aea21302c6be04131538509849817c9a500ab380eea0170ad7662541"
    end
    on_arm do
      url "https://github.com/Stoffbergie/site/releases/download/v#{version}/site-aarch64-apple-darwin.tar.gz"
      sha256 "66e5f8f3a9e2eceb9f6ac51ecf6b676091f6cec894a9f203855806549a36f777"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/site/releases/download/v#{version}/site-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e2b7e1553d5b230f74d5b77c505addae68361625ac710b5a154631a57cfe3807"
    end
    on_arm do
      url "https://github.com/Stoffbergie/site/releases/download/v#{version}/site-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cbe90f120078924775c547ce13edad75c79cc0668c9a50343ba8ef61d1c13073"
    end
  end

  def install
    bin.install "site"
  end

  test do
    assert_match "site", shell_output("#{bin}/site --version")
  end
end
