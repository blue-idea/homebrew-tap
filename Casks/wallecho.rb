cask "wallecho" do
  version "0.1.0"
  sha256 "0bdec42cf0fc1260afe88b168be14b9a74a988b818836dfa0ec70165b48de148"

  url "https://github.com/blue-idea/WallEcho/releases/download/v#{version}/WallEcho-macOS.zip"
  name "WallEcho"
  desc "Multi-monitor wallpaper manager"
  homepage "https://github.com/blue-idea/WallEcho"

  auto_updates true
  depends_on :macos

  app "WallEcho.app"
end
