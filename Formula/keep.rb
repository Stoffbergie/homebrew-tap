class Keep < Formula
  desc "Share files from your terminal with a link"
  homepage "https://github.com/Stoffbergie/keep"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-x86_64-apple-darwin.tar.gz"
      sha256 "9cd4fe93a90909f2b75470761c48b15fc66b91262b9d9ca6777b7e1ba1e49222"
    end
    on_arm do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-aarch64-apple-darwin.tar.gz"
      sha256 "019a345aaa73762f22dede866183b59b62281e1678dbb68a5b105977b4f16e1c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b302992f28c80ee38d2d6bd9653487c03ad839e23f93d4de8b232a580a89f629"
    end
    on_arm do
      url "https://github.com/Stoffbergie/keep/releases/download/v#{version}/keep-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ace8824e1ec4c7c5751a93d472d242a573557441e4a58d63893b72964a6058f"
    end
  end

  def install
    bin.install "keep"
  end

  test do
    assert_match "keep", shell_output("#{bin}/keep --version")
  end
end
