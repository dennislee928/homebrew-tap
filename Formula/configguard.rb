class Configguard < Formula
  desc "Find, explain, fix and verify secrets in container and CI configuration"
  homepage "https://github.com/dennislee928/ConfigGuard"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.0/configguard-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "5be34e3661aa0458045535a99b7ffef85f388e1b4210651113e3e1c413144079"
    end
    on_intel do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.0/configguard-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "d2a93e740aeb77f93cb8c176ff3d1f28de5afd09852f27654cb6b67142831602"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.0/configguard-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eb5004088fe3f4ec015b349afe5731c71ade7b047aa420279a63b8eec1533493"
    end
    on_intel do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.0/configguard-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9afe1795c2aaa731766896dc30f78b7918364fa124fd784693028c1c17a10616"
    end
  end

  def install
    bin.install "configguard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/configguard --version")
  end
end
