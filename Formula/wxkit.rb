class Wxkit < Formula
  desc "WeChat toolkit for AI agents and the command line"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.10.1"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.10.1/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "2e5063c92afd35135ec8ab47e1543c82ec67c5c4240f73852352760b97b42607"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.10.1/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "e519b76d8999f1bf6bc8280ae54ffa63471bc0e5eb7ceb65c43040c5e6d9db9e"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
