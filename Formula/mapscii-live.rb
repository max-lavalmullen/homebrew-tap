class MapsciiLive < Formula
  desc "Braille & ASCII terminal world map with live Google Maps, Apple Maps & OSM data"
  homepage "https://github.com/max-lavalmullen/mapscii-live"
  url "https://github.com/max-lavalmullen/mapscii-live/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "42e54072e87f1713e8ce3990a360f5d2cc15e5eb9838d430476d11c3ddeea7a7"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mapscii-live --version")
  end
end
