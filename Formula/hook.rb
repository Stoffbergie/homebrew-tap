class Hook < Formula
  desc "Capture, inspect and replay webhooks to localhost"
  homepage "https://github.com/Stoffbergie/hook"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-x86_64-apple-darwin.tar.gz"
      sha256 "ed81eeacc267eeecfe015ae95c372b007dbd1b1e6aea41672eeacce21aee77da"
    end
    on_arm do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-aarch64-apple-darwin.tar.gz"
      sha256 "5d80583e5a3d5aa8395aecf88c1434e3e78f5350cfa9ee2ac303b0cdbed69a5b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b1e910a5977cbdaad8b1c8b0f7fc707c6148520eb52b40088b417bd840e69da7"
    end
    on_arm do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "501c9fd567bb01bbdceae8e43710f299c9a17d269da158dfe6814c0bcf26ec25"
    end
  end

  def install
    bin.install "hook"
  end

  test do
    assert_match "hook", shell_output("#{bin}/hook --version")
  end
end
