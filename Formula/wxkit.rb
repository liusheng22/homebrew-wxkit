class Wxkit < Formula
  desc "Cross-platform local read-only WeChat 4.x CLI (contacts, sessions, messages, emojis)"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.8.0"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.8.0/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "520b44ff2b4595a24b5ff0eae1bc5b862d3254c892e93931b3d8ad28a427a8d4"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.8.0/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "d2007c4501c47ed167ce705d3fbcde0e8d2774097b291d9b8f9f6a52ee2bc28d"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
