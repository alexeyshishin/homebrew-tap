class Sampan < Formula
  desc "Docker and containerd in a Lima VM"
  homepage "https://github.com/alexeyshishin/sampan"
  url "https://github.com/alexeyshishin/sampan/releases/download/sampan/v0.3.0/sampan-0.3.0-darwin-arm64.tar.gz"
  version "0.3.0"
  sha256 "42e10ff7df1d7c4bbf566198ae471e09b71e04146a1c2a91af8a69946fd077e2"
  license "MIT"

  depends_on arch: :arm64
  depends_on "docker"
  depends_on "lima"
  depends_on macos: :sequoia

  def install
    bin.install "sampan"
  end

  test do
    assert_match "sampan #{version}", shell_output(bin/"sampan")
  end
end
