class Wxkit < Formula
  desc "Cross-platform local read-only WeChat 4.x CLI (contacts, sessions, messages, emojis)"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.6.0"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.6.0/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "cb76009b499dbe43c8a3866b4c3efed7cd74587618e179304619b9296433c70c"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.6.0/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "fd7eaecdc4b516bc21d61cc8a89d3a70f972cdf56957fe8bb71ea8cb8bd09099"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
