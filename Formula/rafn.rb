class Rafn < Formula
  desc "Lightweight benchmark uploader"
  homepage "https://rafn.dev"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/voron-software/rafn/releases/download/v0.2.0/rafn-aarch64-apple-darwin.tar.gz"
      sha256 "f71b36020cfd7d66cecd226fe0d283ec0f0dc7dea7988a403821bbe505113e22"
    end
    on_intel do
      url "https://github.com/voron-software/rafn/releases/download/v0.2.0/rafn-x86_64-apple-darwin.tar.gz"
      sha256 "a8659d991e4334920708ed084027ad24bab4db1a1896cebde72c6a62a7c7eac4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voron-software/rafn/releases/download/v0.2.0/rafn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "26411899527a959ba68e609da40d509aeb7b43b4c33c495d1f049ee6ec0fda98"
    end
    on_intel do
      url "https://github.com/voron-software/rafn/releases/download/v0.2.0/rafn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d248fbaa9c9100ed0847a2e7fb471cbe12437d45fdbea3ac3f70640e95ede85e"
    end
  end

  def install
    bin.install "rafn"
  end

  test do
    assert_match "rafn", shell_output("#{bin}/rafn --version")
  end
end
