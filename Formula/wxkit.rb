class Wxkit < Formula
  desc "Cross-platform local read-only WeChat 4.x CLI (contacts, sessions, messages, emojis)"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.3.0"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.3.0/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "64f70293dc100a4c44395a6b06ce765bcdf04c28237d2a1575c5faca158edc20"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.3.0/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "2c987a18a67eea01557e139dda7f973472e25b06d2da3db8549c3fd86e6d90b8"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
