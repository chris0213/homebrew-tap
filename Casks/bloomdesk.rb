cask "bloomdesk" do
  version "1.0.1"
  sha256 "cdc6e1dce3e5b6c3a28d6ce2fe2f3ad20e40e340b1df7ed8207e75f98b7b8e58"

  url "https://github.com/chris0213/BloomDesk/releases/download/v#{version}/BloomDesk-#{version}-universal.dmg",
      verified: "github.com/chris0213/BloomDesk/"
  name "BloomDesk"
  desc "透明桌面花艺小组件与花艺工作室"
  homepage "https://github.com/chris0213/BloomDesk"

  depends_on macos: ">= :ventura"

  app "BloomDesk.app"

  # 本 App 未做 Apple 公证（个人免费项目）。Homebrew 下载本身不带浏览器隔离，
  # 这里再显式清除一次隔离属性，保证安装后可直接打开。
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/BloomDesk.app"]
  end

  zap trash: [
    "~/Library/Application Support/BloomDesk",
    "~/Library/Preferences/local.bloomdesk.app.plist",
  ]
end
