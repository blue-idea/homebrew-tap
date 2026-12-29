cask "spanwall" do
  version "0.1.0"
  sha256 "593d6734e4dfc43eda76bfd491521f78e04b56bcd78c3c855dc2217b31639467"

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
