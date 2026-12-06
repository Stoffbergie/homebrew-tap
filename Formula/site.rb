class Site < Formula
  desc "Deploy static files to a live URL in one command"
  homepage "https://github.com/Stoffbergie/site"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/site/releases/download/v#{version}/site-x86_64-apple-darwin.tar.gz"
      sha256 "839e6685a2e5b5004bfa8e59b1d701cac8becc34e5fa1e74ead290e2a4b4409c"
    end
    on_arm do
      url "https://github.com/Stoffbergie/site/releases/download/v#{version}/site-aarch64-apple-darwin.tar.gz"
      sha256 "725971b1448c98b8fc14b1f567394b60490d3a30ca7d813b8b74ceb8ce2adca3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/site/releases/download/v#{version}/site-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d6df75a7637122505bb9aa146eb619cec28cf079e71d27867408a7e0a64db6cd"
    end
    on_arm do
      url "https://github.com/Stoffbergie/site/releases/download/v#{version}/site-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f293c61de0da776ff9be6839c87654d84a069b3b981d6b1d671597650f24a87d"
    end
  end

  def install
    bin.install "site"
  end

  test do
    assert_match "site", shell_output("#{bin}/site --version")
  end
end
