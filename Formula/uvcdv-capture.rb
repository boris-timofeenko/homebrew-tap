class UvcdvCapture < Formula
  desc "Lossless MiniDV capture over USB (UVC DV payload) — no FireWire needed"
  homepage "https://github.com/boris-timofeenko/uvcdv-capture"
  url "https://github.com/boris-timofeenko/uvcdv-capture/archive/refs/tags/v1.14.0.tar.gz"
  sha256 "d6098837246370d808741e5f8764ff8be7af8fdc47ae33441d08742ecdd5d2cf"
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
