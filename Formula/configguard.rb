class Configguard < Formula
  desc "Find, explain, fix and verify secrets in container and CI configuration"
  homepage "https://github.com/dennislee928/ConfigGuard"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.2/configguard-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "66d94d4c59e5a5089b49989661ab6b82c3e04bca8c0b25dbaf267ed6f58b49ce"
    end
    on_intel do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.2/configguard-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "5f3301b4623f2ae340331b3cd59b23117aa76a2588c3e9593336967796467063"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.2/configguard-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "867b380564641d7b9adf12b0cc4aeb88b966ad4300b335573a8cfee1aaa40289"
    end
    on_intel do
      url "https://github.com/dennislee928/ConfigGuard/releases/download/v0.1.2/configguard-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c45333b14a27206ae1bee2dc5c2661e28e50269de95f7c3f4316041d0171d8df"
    end
  end

  def install
    bin.install "configguard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/configguard --version")
  end
end
