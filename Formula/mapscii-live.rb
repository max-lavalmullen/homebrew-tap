class MapsciiLive < Formula
  desc "Braille & ASCII terminal world map with live Google Maps, Apple Maps & OSM data"
  homepage "https://github.com/max-lavalmullen/mapscii-live"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/max-lavalmullen/mapscii-live/releases/download/v2.0.0/mapscii-live-v2.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "448547fe24a50b2e90059028ca6ccdd75545fd90c16ef225d687e31075906508"
    end
    on_intel do
      url "https://github.com/max-lavalmullen/mapscii-live/archive/refs/tags/v2.0.0.tar.gz"
      sha256 "944dde93d9102cb1317baebdb14bee9b2bc034c8786480cc08d2f0c08526ebc6"
      depends_on "rust" => :build
    end
  end

  on_linux do
    url "https://github.com/max-lavalmullen/mapscii-live/archive/refs/tags/v2.0.0.tar.gz"
    sha256 "944dde93d9102cb1317baebdb14bee9b2bc034c8786480cc08d2f0c08526ebc6"
    depends_on "rust" => :build
  end

  def install
    if File.exist?("mapscii-live")
      bin.install "mapscii-live"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mapscii-live --version")
  end
end
