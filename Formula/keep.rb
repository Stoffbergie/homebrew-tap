class Keep < Formula
  desc "Share files from your terminal with a link"
  homepage "https://github.com/Stoffbergie/keep"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-x86_64-apple-darwin.tar.gz"
      sha256 "f6b9c94ab9866b93ab2460ad71b6f52ef955c4c313203148547048ab100e5977"
    end
    on_arm do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-aarch64-apple-darwin.tar.gz"
      sha256 "2da9216e148b8fe99cadead2d0695ed2a5c6e0d702af8478a7c9d223da75c2cf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f84bba2774e04a422dfe5fb95a034ca02113b11a630ac88194480b002880a08e"
    end
    on_arm do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "38f79b5723a5aeee8804b3eaa586d2e281a2bfbaf96831a9e7dccafc96b82b96"
    end
  end

  def install
    bin.install "keep"
  end

  test do
    assert_match "keep", shell_output("#{bin}/keep --version")
  end
end
