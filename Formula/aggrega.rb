# Written by every Aggrega release from packaging/homebrew/aggrega.rb.in in
# https://github.com/aggrega-ai/aggrega-cli; a change made here is replaced by
# the next release.
class Aggrega < Formula
  desc "Deterministic ahead-of-time compiler for deployment artifacts"
  homepage "https://aggrega.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.9/aggrega-0.10.9-darwin-arm64"
      sha256 "551b558c4a46b93d3146502c09f007323f1c3a7b1dba4b80ebb2339d7d311417"
    end
    on_intel do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.9/aggrega-0.10.9-darwin-amd64"
      sha256 "0afac3b91e0f6de04ea9ec27a8fc9f52dd16dccab783ab76446a5a7b4a9259af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.9/aggrega-0.10.9-linux-arm64"
      sha256 "70b5ec86a7effd3c21805b17ac71e3db1279591d19066c41596343b2b2848e7a"
    end
    on_intel do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.9/aggrega-0.10.9-linux-amd64"
      sha256 "c662dc4aab246016389cc50c20c9f4f4c23974ad0ec4701948e050fbcbeb1000"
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
