class Openabcode < Formula
  desc "AI coding agent with task routing and hosted gateway"
  homepage "https://openabcode.com"
  license "AGPL-3.0"
  version "1.6.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.6.1/openabcode-darwin-arm64.tar.gz"
      sha256 "f3ac1752feacfaa06f7aa14efe096390aca5dc82b1d8f86ec03de9781f060b4b"
    else
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.6.1/openabcode-darwin-x64.tar.gz"
      sha256 "e212a5d0c02156fdcdfd8b33a5f93da275e4659f4a308120d7fde9d6eede19db"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.6.1/openabcode-linux-arm64.tar.gz"
      sha256 "5ba6685b041d24158eaf3069f76e992e336eef074726b56077ad05e42f9cf66e"
    else
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.6.1/openabcode-linux-x64.tar.gz"
      sha256 "d9f8a6801400b44d51343426ebe7fa0958ace04dd165e202bd536b1c32793612"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"openabcode" => "openabcode"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/openabcode --version")
  end
end
