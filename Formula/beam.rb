class Beam < Formula
  desc "Share local servers through public HTTPS URLs"
  homepage "https://github.com/Stoffbergie/beam"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/Stoffbergie/beam/releases/download/v#{version}/beam-x86_64-apple-darwin.tar.gz"
      sha256 "d798cdfde47510bdc88e54742c0ed15b73c9ea9c81365dd8cd1f384b3eea56dd"
    end
    on_arm do
      url "https://github.com/Stoffbergie/beam/releases/download/v#{version}/beam-aarch64-apple-darwin.tar.gz"
      sha256 "5a0637865afe4a835591050dd51254c821f44ba6ab4d1bb79641df1dc010810c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Stoffbergie/beam/releases/download/v#{version}/beam-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77c2b51acf901bc266a39b20377d8d44cb8159efddc46c2ef398d45e070b7ae7"
    end
    on_arm do
      url "https://github.com/Stoffbergie/beam/releases/download/v#{version}/beam-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea90c4a9444bb7ee251da0cbd80fd1bba4e1afe86f4f67cb146cef6c10a7561b"
    end
  end

  def install
    bin.install "beam"
  end

  test do
    assert_match "beam", shell_output("#{bin}/beam --version")
  end
end
