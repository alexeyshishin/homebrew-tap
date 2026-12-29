class Sampan < Formula
  desc "Docker and containerd in a Lima VM"
  homepage "https://github.com/alexeyshishin/sampan"
  url "https://github.com/alexeyshishin/sampan/releases/download/sampan/v0.2.2/sampan-0.2.2-darwin-arm64.tar.gz"
  version "0.2.2"
  sha256 "b199a18fcad9cda74e7b020fd2394f6f72cac2f6c809e1a08cecd38296f7a96b"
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
