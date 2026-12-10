class Openabcode < Formula
  desc "AI coding agent with task routing and hosted gateway"
  homepage "https://openabcode.com"
  license "AGPL-3.0-or-later"
  version "1.4.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.4.0/openabcode-darwin-arm64.tar.gz"
      sha256 "4b19fa655bcca2a47a9317d990198515bc168e5b9a2adaea69b0ec0b62e497ec"
    else
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.4.0/openabcode-darwin-x64.tar.gz"
      sha256 "1401fd03fd0e2a1df764927617de6a4f747180cf4c7b4ec0cd269489144807e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.4.0/openabcode-linux-arm64.tar.gz"
      sha256 "17764ba3277f22ed7a543c8e3fdeb069eb9f04db581251d5fbf81eb7263cfe79"
    else
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.4.0/openabcode-linux-x64.tar.gz"
      sha256 "80e640f7279f87428d073e12f0864a6d4cfc8df8f077f9296d8fb60e247b1a71"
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
