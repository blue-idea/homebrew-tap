cask "spanwall" do
  version "0.1.1"
  sha256 "0a569adde3a3c36bd07e7a82443b77f18621e1d4a9818d72d88469818feec0d9"

  url "https://github.com/blue-idea/SpanWall/releases/download/v#{version}/SpanWall.dmg"
  name "SpanWall"
  desc "Multi-monitor wallpaper manager"
  homepage "https://github.com/blue-idea/SpanWall"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "SpanWall.app"
end
