class Hook < Formula
  desc "Capture, inspect and replay webhooks to localhost"
  homepage "https://github.com/Stoffbergie/hook"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-x86_64-apple-darwin.tar.gz"
      sha256 "c4fe3493ca584d700bfd5e274212f57e4cf35b6f2d63033a3dc6a084c85b127d"
    end
    on_arm do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-aarch64-apple-darwin.tar.gz"
      sha256 "d4b565f0ea431f35cc9e1aafb66df9d8c9582947e1d9de292c9a72b524a150e1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9984f4aed3ec1131f4c0626eb800d077ca655f744a951f5f4a03024964c8d5b"
    end
    on_arm do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fcd5b12321f0952ac7385a4f13a1e9e6cd88f015b855ed5842ed8858095c6e9a"
    end
  end

  def install
    bin.install "hook"
  end

  test do
    assert_match "hook", shell_output("#{bin}/hook --version")
  end
end
