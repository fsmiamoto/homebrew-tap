class Ralfinho < Formula
  desc "There are many Ralphs out there, but this one is mine."
  homepage "https://github.com/fsmiamoto/ralfinho"
  version "0.0.0"

  # This formula is auto-updated by GoReleaser on each release.
  # The placeholder URLs and SHAs below will be replaced on first publish.

  on_macos do
    on_arm do
      url "https://github.com/fsmiamoto/ralfinho/releases/download/v#{version}/ralfinho_#{version}_darwin_arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/fsmiamoto/ralfinho/releases/download/v#{version}/ralfinho_#{version}_darwin_amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fsmiamoto/ralfinho/releases/download/v#{version}/ralfinho_#{version}_linux_arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/fsmiamoto/ralfinho/releases/download/v#{version}/ralfinho_#{version}_linux_amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "ralfinho"
  end

  test do
    system "#{bin}/ralfinho", "--version"
  end
end
