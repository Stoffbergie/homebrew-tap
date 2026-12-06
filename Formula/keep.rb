class Keep < Formula
  desc "Share files from your terminal with a link"
  homepage "https://github.com/Stoffbergie/keep"
  version "0.8.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-x86_64-apple-darwin.tar.gz"
      sha256 "f03d6bc4193331c99c72bcdf059875791eeedfab10110cfc58288a552ab1a619"
    end
    on_arm do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-aarch64-apple-darwin.tar.gz"
      sha256 "07f6afb1c24c7b0dab952f75d492e6025c8fa84b5ed8952bec2e2d0dee506dcd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d05d643a8ccbcf599e8020253f8e46ca521096c1a8e742b0d8c7c704c9f341ec"
    end
    on_arm do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5f6fe47769e48874642bfb976ddcedf9fba9217567b5fcd1992a64f7b956306"
    end
  end

  def install
    bin.install "keep"
  end

  test do
    assert_match "keep", shell_output("#{bin}/keep --version")
  end
end
