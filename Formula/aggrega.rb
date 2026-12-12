# Written by every Aggrega release from packaging/homebrew/aggrega.rb.in in
# https://github.com/aggrega-ai/aggrega-cli; a change made here is replaced by
# the next release.
class Aggrega < Formula
  desc "Deterministic ahead-of-time compiler for deployment artifacts"
  homepage "https://aggrega.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.6/aggrega-0.10.6-darwin-arm64"
      sha256 "dea856460fcb03c10280ebfeaf9ef3cc2f92df9fb063d1ab475c9ac49114bf7c"
    end
    on_intel do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.6/aggrega-0.10.6-darwin-amd64"
      sha256 "508608495132f0ac2c2ff09201fa510f56870abb1d1288105e0ef4660a37016c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.6/aggrega-0.10.6-linux-arm64"
      sha256 "1e96e90c31d308a9d92636488e68fa3cdbe050dfd4bf42d810db7b9e6b378557"
    end
    on_intel do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.6/aggrega-0.10.6-linux-amd64"
      sha256 "f6fee5f934adcbe59684fe94a501baf31a6cc4d2596bbfb6ddf8d5a067c0eb51"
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
