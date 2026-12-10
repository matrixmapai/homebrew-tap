class Openabcode < Formula
  desc "AI coding agent with task routing and hosted gateway"
  homepage "https://openabcode.com"
  license "AGPL-3.0-or-later"
  version "1.4.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.4.1/openabcode-darwin-arm64.tar.gz"
      sha256 "73ac1ecc8e700de60e96c1b2b65feaac5926a57c381f3219e1b8e46eb21799c1"
    else
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.4.1/openabcode-darwin-x64.tar.gz"
      sha256 "af356417b68bce4861bc7ec3ce6cf4ce2a0119d92b2e02c3d498d63514f964fb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.4.1/openabcode-linux-arm64.tar.gz"
      sha256 "9f3fe870411a7b734de6b0c2ce2b60fb46408fa9d8c79726232e0e4710064e12"
    else
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.4.1/openabcode-linux-x64.tar.gz"
      sha256 "d89df0420bad90f04cc6f331775960ab05be2f1398d3fdf24b68cfb6c01f5c27"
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
