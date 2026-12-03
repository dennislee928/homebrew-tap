class Configguard < Formula
  desc "Find, explain, fix and verify secrets in container and CI configuration"
  homepage "https://github.com/dennislee928/ConfigGuard"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.3/configguard-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "49da6d863eaf22e2c1e09188658989807ea8a0593a472be067437e2ed1342de3"
    end
    on_intel do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.3/configguard-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "e26c1255df8eef4b4a01d573f612523ffc4e38b1afac139ffb58aee4e9ec3d44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.3/configguard-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a41c365a8716048f1c59c3e0a438390a4a6f2981e5741b83a995abe23057c2c0"
    end
    on_intel do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.3/configguard-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ffc1f7dd9af98da7335c4236f87e478f277efe778b409c813c6f1a0e4305b32e"
    end
  end

  def install
    bin.install "configguard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/configguard --version")
  end
end
