class Winery < Formula
  desc "CLI tool for managing Wine on macOS"
  homepage "https://github.com/viktor-svirsky/winery"
  url "https://github.com/viktor-svirsky/winery/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "PLACEHOLDER"
  license "GPL-3.0"

  depends_on :macos
  depends_on xcode: ["16.0", :build]

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/winery"
  end

  test do
    assert_match "Winery", shell_output("#{bin}/winery --help")
  end
end
