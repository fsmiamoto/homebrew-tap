class Orbita < Formula
  desc "MacBook notch status bar for AeroSpace workspaces and system widgets"
  homepage "https://github.com/fsmiamoto/orbita"
  url "https://github.com/fsmiamoto/orbita/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "7a752c243ccbe80c0b1ca85bf9562df786daf17013ed40b27b7c365849a88858"

  depends_on macos: :sequoia

  def install
    system "make", "app", "SWIFT_FLAGS=--disable-sandbox"
    libexec.install ".build/orbita.app"
    (libexec/"Browser").install "Browser/YouTubeMusic"
    (libexec/"scripts").install "scripts/install-youtube-music", "scripts/youtube-music-host"
    (bin/"orbita").write <<~SH
      #!/bin/sh
      if [ "$1" = "--version" ]; then
        exec /usr/bin/plutil -extract CFBundleShortVersionString raw "#{opt_libexec}/orbita.app/Contents/Info.plist"
      fi
      exec /usr/bin/open -g "#{opt_libexec}/orbita.app" --args "$@"
    SH
  end

  def caveats
    <<~EOS
      Run orbita to open the bar. Right-click it to quit.
      Install and start AeroSpace to see your workspaces.

      For macOS music controls, run brew install media-control and restart orbita.
      To set up the optional YouTube Music extension for Chrome, run
        #{opt_libexec}/scripts/install-youtube-music
      and follow the printed instructions.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orbita --version").strip
    system "/usr/bin/codesign", "--verify", "--strict", libexec/"orbita.app"
    assert_path_exists libexec/"Browser/YouTubeMusic/manifest.json"
    assert_predicate libexec/"scripts/install-youtube-music", :executable?
    assert_predicate libexec/"scripts/youtube-music-host", :executable?
  end
end
