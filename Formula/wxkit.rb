class Wxkit < Formula
  desc "Cross-platform local read-only WeChat 4.x CLI (contacts, sessions, messages, emojis)"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.4.0"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.4.0/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "5a5e58bcb723c40e36f818de456d33f7571e76a0f8dcf6affda91d3640f85ab9"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.4.0/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "ed304bd4078ad2ba17bc99a60886e3f2971685513e60e49435b3fe2adec6eb37"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
