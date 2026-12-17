class Wxkit < Formula
  desc "WeChat toolkit for AI agents and the command line"
  homepage "https://github.com/liusheng22/wxkit"
  version "0.10.0"
  license "MIT"

  on_arm do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.10.0/wxkit-aarch64-apple-darwin.tar.gz"
    sha256 "487e0f6a7bbce0d8e4e3ae53156ca04722df31b89b1f07a855fa5c34f02181ba"
  end

  on_intel do
    url "https://github.com/liusheng22/wxkit/releases/download/v0.10.0/wxkit-x86_64-apple-darwin.tar.gz"
    sha256 "9fa08afb28a47dd513b6448a1e49bce376b3b9359d8a2bf07ec58b2fdfa52222"
  end

  def install
    bin.install "wxkit"
  end

  test do
    assert_match "wxkit", shell_output("#{bin}/wxkit --help")
  end
end
