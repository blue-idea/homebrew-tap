cask "liorui" do
  version "0.1.4"
  sha256 "acb5e7bb58c1299ad275b54197b816bba549e123ead76405ea5889c7ad5c6273"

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
