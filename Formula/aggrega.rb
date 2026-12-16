# Written by every Aggrega release from packaging/homebrew/aggrega.rb.in in
# https://github.com/aggrega-ai/aggrega-cli; a change made here is replaced by
# the next release.
class Aggrega < Formula
  desc "Deterministic ahead-of-time compiler for deployment artifacts"
  homepage "https://aggrega.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.7/aggrega-0.10.7-darwin-arm64"
      sha256 "4e517e0c1a10158495fa2adc74f064c448663c16403ca2059a8adcd4185b7f05"
    end
    on_intel do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.7/aggrega-0.10.7-darwin-amd64"
      sha256 "1901cbaa61d522395c05e2d9bdaa73887a7fb5ba3a763f3fb33b94a809185b65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.7/aggrega-0.10.7-linux-arm64"
      sha256 "7f59f4bff7021cfdb42fd42166b47125a71227627dc1022e696eb12501f9d77d"
    end
    on_intel do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.7/aggrega-0.10.7-linux-amd64"
      sha256 "6ca72a46150f3a8e7ea38f490357b2d7f4e213ea83ad450bf7492c2c7b7f0f52"
    end
  end

  def install
    # The download is the executable itself, staged under the file name its
    # address ends in.
    bin.install File.basename(stable.url) => "aggrega"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aggrega version")
  end
end
