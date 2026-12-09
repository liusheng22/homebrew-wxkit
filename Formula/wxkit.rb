class Wxkit < Formula
  desc "Cross-platform local read-only WeChat 4.x CLI (contacts, sessions, messages, emojis)"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.7.1"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.7.1/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "ecd99d16f724ceb1bf6dddd33728e04ffa5270b24e89eb209c8aa615be065a45"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.7.1/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "ee69990173e383881acc2f03a8ae190216edd6e5eacd1a1438058a770ac066c1"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
