# Written by every Aggrega release from packaging/homebrew/aggrega.rb.in in
# https://github.com/aggrega-ai/aggrega-cli; a change made here is replaced by
# the next release.
class Aggrega < Formula
  desc "Deterministic ahead-of-time compiler for deployment artifacts"
  homepage "https://aggrega.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.10/aggrega-0.10.10-darwin-arm64"
      sha256 "6c816f1dcd790a55cc26d1f93e54c5e4372d8eec75eb5062ba5aa5099bdcee04"
    end
    on_intel do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.10/aggrega-0.10.10-darwin-amd64"
      sha256 "01d0300759eef90fa5e48c6122a3657c71255718ca817a3bf2beb8788bb291cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.10/aggrega-0.10.10-linux-arm64"
      sha256 "d3017f64fac488e9e58d8effc5c78ff4ab8997a8b201709612eec537cdb9634a"
    end
    on_intel do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.10/aggrega-0.10.10-linux-amd64"
      sha256 "19b164afa7f83ee21506f6dde8d552522c26cd6f0bf4c9956814a8f52c26c59e"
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
