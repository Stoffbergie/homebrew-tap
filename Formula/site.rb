class Site < Formula
  desc "Deploy static files to a live URL in one command"
  homepage "https://github.com/Stoffbergie/site"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/site/releases/download/v#{version}/site-x86_64-apple-darwin.tar.gz"
      sha256 "030ed6757a361913677077937c649135d688bbab205afa0c844674890015995f"
    end
    on_arm do
      url "https://github.com/Stoffbergie/site/releases/download/v#{version}/site-aarch64-apple-darwin.tar.gz"
      sha256 "bbece42b5daea71e965758ace956a2df64985fdb6575ebd597b7c312dee2a2be"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/site/releases/download/v#{version}/site-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e023e359b45b960bf9e84c2d304f87a004e2f83b8575c47728aead286555d4fc"
    end
    on_arm do
      url "https://github.com/Stoffbergie/site/releases/download/v#{version}/site-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1616819792a39c6174deebdc71d8e00347ea2e1dbc698a0cb2dab8fbb71df044"
    end
  end

  def install
    bin.install "site"
  end

  test do
    assert_match "site", shell_output("#{bin}/site --version")
  end
end
