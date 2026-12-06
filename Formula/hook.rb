class Hook < Formula
  desc "Capture, inspect and replay webhooks to localhost"
  homepage "https://github.com/Stoffbergie/hook"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-x86_64-apple-darwin.tar.gz"
      sha256 "f381f5d4e7b8a20386e6ffe9ee32c77de1d5ce0a94cf233cb480da68802d8c97"
    end
    on_arm do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-aarch64-apple-darwin.tar.gz"
      sha256 "1d17ca2a518ea6539ccf85c9b2dbcab2fc6779b6e97e38c7cd4ff33ac8cffac0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fee0e9756715ec376978135fbaf8dad43a47bf380ef0d9424e2b3f41bc5bbdab"
    end
    on_arm do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e1cd98797dc7b3431f1d72e52a351a1142aa7f365e4d1c501f1595cf428c192"
    end
  end

  def install
    bin.install "hook"
  end

  test do
    assert_match "hook", shell_output("#{bin}/hook --version")
  end
end
