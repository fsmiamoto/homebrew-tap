class Orbita < Formula
  desc "MacBook notch status bar for AeroSpace workspaces and system widgets"
  homepage "https://github.com/fsmiamoto/orbita"
  url "https://github.com/fsmiamoto/orbita/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "b7712cc035e2d780494c96e1bd809e3bd0351f136fbe3b77ba28a30b5e986825"

  depends_on macos: :sequoia

  def install
    system "make", "app", "SWIFT_FLAGS=--disable-sandbox"
    libexec.install ".build/orbita.app"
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
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orbita --version").strip
    system "/usr/bin/codesign", "--verify", "--strict", libexec/"orbita.app"
  end
end
