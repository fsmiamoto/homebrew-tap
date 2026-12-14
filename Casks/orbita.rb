cask "orbita" do
  version "0.9.1"
  sha256 "7aaa7bcd8d28ed0c58fac22403a851d609f20fcb82d795bef6295e3d1759fc71"

  url "https://github.com/fsmiamoto/orbita/releases/download/v#{version}/orbita-#{version}-cask-arm64.zip"
  name "Orbita"
  desc "MacBook notch status bar for AeroSpace workspaces and system widgets"
  homepage "https://github.com/fsmiamoto/orbita"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Orbita.app"
  binary "bin/orbita"

  uninstall quit: "com.github.fsmiamoto.orbita"

  caveats <<~EOS
    Open Orbita from Applications or Spotlight. Right-click the bar to quit.
    For YouTube Music and Devin in Brave or Chrome, run orbita --install-browser
    and follow the printed instructions.
  EOS
end
