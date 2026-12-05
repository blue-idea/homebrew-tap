cask "liorui" do
  version "0.1.5"
  sha256 "a5a435a017f2463acf6c7634507439da22437cfd05fc9395135f3d859075b5e9"

  url "https://github.com/blue-idea/liorui/releases/download/v#{version}/LiorUI.dmg"
  name "LiorUI"
  desc "Local-first AI desktop workspace for turning ideas into runnable prototypes"
  homepage "https://github.com/blue-idea/liorui"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "LiorUI.app"

  # 安装后仅清理 LiorUI.app 的隔离属性，避免影响其他应用。
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/LiorUI.app"]
  end

  zap trash: [
    "~/Library/Application Support/LiorUI",
    "~/Library/Caches/com.wails.liorui",
    "~/Library/Preferences/com.wails.liorui.plist",
    "~/Library/Saved Application State/com.wails.liorui.savedState",
  ]
end
