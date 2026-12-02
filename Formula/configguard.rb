class Configguard < Formula
  desc "Find, explain, fix and verify secrets in container and CI configuration"
  homepage "https://github.com/dennislee928/ConfigGuard"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.1/configguard-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "bc2c9b4ccebb36644530fd93aa0794cd4504ca90f039970ce5f54324aa05f87b"
    end
    on_intel do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.1/configguard-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "c9a9e6bbb459438b25ccef27971c73574a3ea38c90df21c297d6f4bcda57c32f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.1/configguard-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1a9c9b245da3510932b88a8282a7ef0802707dec0e10640c47211726636cda3"
    end
    on_intel do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.1/configguard-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f0aedd4ff5918e6593c4e1e5913c755d5fa07ae459558e2acfd338c2c6fe850"
    end
  end

  def install
    bin.install "configguard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/configguard --version")
  end
end
