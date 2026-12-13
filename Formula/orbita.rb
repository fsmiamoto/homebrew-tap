class Orbita < Formula
  desc "MacBook notch status bar for AeroSpace workspaces and system widgets"
  homepage "https://github.com/fsmiamoto/orbita"
  url "https://github.com/fsmiamoto/orbita/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "0451b10d28810ea23e2eba3dadfc3e518f860cccab5585caa810fa2e78004bc7"

  depends_on macos: :sequoia

  def install
    system "make", "app", "SWIFT_FLAGS=--disable-sandbox"
    libexec.install ".build/orbita.app"
    (libexec/"Browser").install "Browser/Orbita", "Browser/YouTubeMusic"
    (libexec/"scripts").install "scripts/browser-host", "scripts/install-browser", "scripts/install-youtube-music"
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
      For YouTube Music controls and unread Devin bots in Brave or Chrome, run
        #{opt_libexec}/scripts/install-browser
      and follow the printed instructions. After upgrading, rerun the installer
      and reload the Orbita extension.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/orbita --version").strip
    system "/usr/bin/codesign", "--verify", "--strict", libexec/"orbita.app"
    assert_path_exists libexec/"Browser/Orbita/manifest.json"
    assert_predicate libexec/"scripts/install-youtube-music", :executable?

    system libexec/"scripts/install-browser"
    support = testpath/"Library/Application Support"
    %w[manifest.json worker.js player.js bots.js].each do |asset|
      assert_path_exists support/"orbita/Browser/#{asset}"
    end
    %w[youtube_music devin].each do |name|
      assert_path_exists support/"Google/Chrome/NativeMessagingHosts/app.orbita.#{name}.json"
      assert_predicate support/"orbita/#{name.tr("_", "-")}-host", :executable?
    end
  end
end
