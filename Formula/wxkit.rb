class Wxkit < Formula
  desc "Cross-platform local read-only WeChat 4.x CLI (contacts, sessions, messages, emojis)"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.5.0"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.5.0/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "017e4ba01fe0cf722dfe5759280b8da2c5872732e431557d80d840d4b6b542e6"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.5.0/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "6b291ec0a3f8dd3fccc769d1ff66adafd8b1e76fcb39c0dd2ad60a6197da93f9"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
