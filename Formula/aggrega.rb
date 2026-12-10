# Written by every Aggrega release from packaging/homebrew/aggrega.rb.in in
# https://github.com/aggrega-ai/aggrega-cli; a change made here is replaced by
# the next release.
class Aggrega < Formula
  desc "Deterministic ahead-of-time compiler for deployment artifacts"
  homepage "https://aggrega.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.5/aggrega-0.10.5-darwin-arm64"
      sha256 "c27683361d1adf6f9b83844e380e6ed542f7408eb43a106d00c3a9dfc2ef18e2"
    end
    on_intel do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.5/aggrega-0.10.5-darwin-amd64"
      sha256 "734451e0cc0e720234a1775bfa666853641f48ead0b234e609676971d00403c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.5/aggrega-0.10.5-linux-arm64"
      sha256 "37569b49b0301eb9983154607481d85c60daaefe7accbe56259dac2992676370"
    end
    on_intel do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.5/aggrega-0.10.5-linux-amd64"
      sha256 "bfdaef05bc2a2920e1cdfc1576ed5c03ee335a88e35090e149d1e02328394ca4"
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
