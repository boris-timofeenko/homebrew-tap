class UvcdvCapture < Formula
  desc "Lossless MiniDV capture over USB (UVC DV payload) — no FireWire needed"
  homepage "https://github.com/boris-timofeenko/uvcdv-capture"
  url "https://github.com/boris-timofeenko/uvcdv-capture/archive/refs/tags/v1.15.1.tar.gz"
  sha256 "f7a89942331f0444c7453f5396c42b9b19813a1d4f8c251fb2276e9660bd1427"
  license "GPL-3.0-or-later"

  depends_on "pkg-config" => :build
  depends_on "libusb"
  depends_on :macos

  def install
    system "make"
    bin.install "uvcdv-capture"
  end

  def caveats
    <<~EOS
      Encoding (--encode/.mp4, --youtube, --prores), image adjustments, VHS
      emulation (--vhs), recorder sound sync (--audio), the terminal preview
      (--preview) and GUI snapshots additionally need ffmpeg at runtime:
        brew install ffmpeg

      The native GUI is not installed by this formula — grab
      "UVCDV Capture.app" from the GitHub releases page, or build it from
      source with `make app`.
    EOS
  end

  test do
    assert_match "uvcdv-capture", shell_output("#{bin}/uvcdv-capture --version")
  end
end
