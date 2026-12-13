class Openabcode < Formula
  desc "AI coding agent with task routing and hosted gateway"
  homepage "https://openabcode.com"
  license "AGPL-3.0-or-later"
  version "1.5.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.5.1/openabcode-darwin-arm64.tar.gz"
      sha256 "6b507597038aebbf201488b7ecdcce231192eb8a72c67405f38481c796d72c4d"
    else
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.5.1/openabcode-darwin-x64.tar.gz"
      sha256 "acae3ed072db7b7236f4da22701ecb059a8cd202ef6157ac0b3b21289576cdba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.5.1/openabcode-linux-arm64.tar.gz"
      sha256 "06bb6ff0045b1c150f640630134547c5d4e18f77456b84f5eb8dc703c6197e38"
    else
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.5.1/openabcode-linux-x64.tar.gz"
      sha256 "9bdf5be5234946c6f831a85fbc33505fd2ac10f4f3df81b22e9eaeed2d8ca889"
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
