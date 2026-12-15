cask "orbita" do
  version "0.11.0"
  sha256 "0e061d30e904213ea3406202d0d9b34c826c5801444fd65d650cf9540c85972c"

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
