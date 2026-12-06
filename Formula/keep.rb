class Keep < Formula
  desc "Share files from your terminal with a link"
  homepage "https://github.com/Stoffbergie/keep"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-x86_64-apple-darwin.tar.gz"
      sha256 "add1d04e93dae7848dcc087d605e815369c68c52cf91a20a8375f5d4d957f1b1"
    end
    on_arm do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-aarch64-apple-darwin.tar.gz"
      sha256 "418a92a8987aeefb1f95e0a53ab4dcaf979b607d222be57006942a5777cd9707"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc4dfe2596373f07e09698dc02384ea799a541008c41f2a5a43bf857331b526a"
    end
    on_arm do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f2a6b32a4dc801f4e0cd9100e0f2abe982e408e19340031961894c56b5d6c8cb"
    end
  end

  def install
    bin.install "keep"
  end

  test do
    assert_match "keep", shell_output("#{bin}/keep --version")
  end
end
