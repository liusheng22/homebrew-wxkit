class Wxkit < Formula
  desc "Cross-platform local read-only WeChat 4.x CLI (contacts, sessions, messages, emojis)"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.9.0"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.9.0/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "3058d82da9e7a0dcf6ec0b5a1ab20602478487beab0be852f9f84743ca647422"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.9.0/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "62e135a8f40af3738498812d73d70e4e7447c035065c82bd8854b3989ce2b438"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
