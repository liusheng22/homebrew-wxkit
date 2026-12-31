class Wxkit < Formula
  desc "WeChat toolkit for AI agents and the command line"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.10.2"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.10.2/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "d6f1054899fd67059ca1dcce92c1c4507bc8a183f099a0ef070eb069dc4e2086"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.10.2/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "6ef4bd964b922d1cd04d5885f47ff5c962f2d31464ef76d160c6114f64910ae2"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
