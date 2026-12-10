class Wxkit < Formula
  desc "Cross-platform local read-only WeChat 4.x CLI (contacts, sessions, messages, emojis)"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.7.2"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.7.2/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "937b87872d3640e696134be9cde19799a9f7c0e2f470818810fbeef29694a874"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.7.2/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "d0d9cc246479fa8372970f80da5c2f0125c97d0462d8f2c01844c3416673bd6f"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
