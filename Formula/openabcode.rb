class Openabcode < Formula
  desc "AI coding agent with task routing and hosted gateway"
  homepage "https://openabcode.com"
  license "AGPL-3.0"
  version "1.6.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.6.0/openabcode-darwin-arm64.tar.gz"
      sha256 "37b00bba1304597548be5013b30cfc915573617c3bc80594a35b629037fdb7ed"
    else
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.6.0/openabcode-darwin-x64.tar.gz"
      sha256 "cb57eeff050a356cb640512828a15fc5d8ed32770c68f49f81a65b948494249c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.6.0/openabcode-linux-arm64.tar.gz"
      sha256 "d4c0039c7d48d46b00ad9319d264e0bbdf5fb8f3479e3264900bcdc8cf5c120f"
    else
      url "https://github.com/matrixmapai/openabcode/releases/download/v1.6.0/openabcode-linux-x64.tar.gz"
      sha256 "3a6ca85e4c3e8f92dc9a918c09f493e1836f492f45239d2a3f89399f823b38ae"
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
