class Hook < Formula
  desc "Capture, inspect and replay webhooks to localhost"
  homepage "https://github.com/Stoffbergie/hook"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-x86_64-apple-darwin.tar.gz"
      sha256 "7443e17e34e8e86b4f69ce32abd3ca5838c6020e49b1193788a921e84ac9d3f1"
    end
    on_arm do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-aarch64-apple-darwin.tar.gz"
      sha256 "257584aec519a5773a76fac860544da92a4138463ba1041b9af85251044196b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78a4ce73b0cf1387a5eace00bd7839fdb99d43bb4d52402e1d64c1bc54015ca4"
    end
    on_arm do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "529aa7d03e63a5cda018fc98b62473cabc178a2b99933048c9d8f93fa568f441"
    end
  end

  def install
    bin.install "hook"
  end

  test do
    assert_match "hook", shell_output("#{bin}/hook --version")
  end
end
