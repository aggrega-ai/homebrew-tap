# Written by every Aggrega release from packaging/homebrew/aggrega.rb.in in
# https://github.com/aggrega-ai/aggrega-cli; a change made here is replaced by
# the next release.
class Aggrega < Formula
  desc "Deterministic ahead-of-time compiler for deployment artifacts"
  homepage "https://aggrega.ai"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.8/aggrega-0.10.8-darwin-arm64"
      sha256 "d74e4aa830865ca4674c32220c1920d4ec20c6ceefa0150bdc0979fc047a3395"
    end
    on_intel do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.8/aggrega-0.10.8-darwin-amd64"
      sha256 "5283f14c632bb67c97e1a363ae5403a7c8a5b1713bd4a630f38896a934c8d4a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.8/aggrega-0.10.8-linux-arm64"
      sha256 "4dde5edf92b73bdfbc75d32a5cda77b92af4b9e9ad727b13a19411bbb6e5ab1d"
    end
    on_intel do
      url "https://github.com/aggrega-ai/aggrega-cli/releases/download/v0.10.8/aggrega-0.10.8-linux-amd64"
      sha256 "e5990cf78ed09789d7e50a9684ad34ef155645cf807de7fa61c1f2cddd50c52c"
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
