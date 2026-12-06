class Hook < Formula
  desc "Capture, inspect and replay webhooks to localhost"
  homepage "https://github.com/Stoffbergie/hook"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-x86_64-apple-darwin.tar.gz"
      sha256 "b9359576f5fa6120b20eeefbdd694e7f437cd80dacabe3460401d1248abbdde5"
    end
    on_arm do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-aarch64-apple-darwin.tar.gz"
      sha256 "fe5022d61aac576ada96d3b119c46a491b9e026609bfdcc801a5a85e1885f347"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f074befbefca8084f36aea9a380a46c2d8534335587c43dd1ea4618474718ece"
    end
    on_arm do
      url "https://github.com/Stoffbergie/hook/releases/download/v#{version}/hook-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7473c4ef39a09d598631b8eae53d3c15178f343f756d859ab76cd1edae88ff39"
    end
  end

  def install
    bin.install "hook"
  end

  test do
    assert_match "hook", shell_output("#{bin}/hook --version")
  end
end
