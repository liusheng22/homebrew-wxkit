class Wxkit < Formula
  desc "Cross-platform local read-only WeChat 4.x CLI (contacts, sessions, messages, emojis)"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.3.0"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.3.0/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "cd535c1ca8a3f327d39a78cea14827b48666c806f6cece59289a4d0d28e2ebd5"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.3.0/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "6fbf1fdf4fb0fdc16b807c16de47e962f85b00dfbf7a60b45ad898219d9422bc"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
