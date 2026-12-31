class Wxkit < Formula
  desc "WeChat toolkit for AI agents and the command line"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.11.0"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.11.0/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "cb267e723105f3ca68c6b053153aefb5e916b53ba6b7d2dae7743701be59090b"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.11.0/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "c7d0a1f1d99b14b2765632083b718dd7ee742379418654c464185a91bb85a1aa"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
