cask "liorui" do
  version "0.2.3"
  sha256 "9c39396b6625abde1a5039505ba841e096539157d4b3e0079503260b681de9c5"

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
