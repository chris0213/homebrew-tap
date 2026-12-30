cask "bloomdesk" do
  version "1.1.1"
  sha256 "d0b0ead7e48e728562d6755ff05e3aefa16dc197603574df3334cd6eb88918bf"

  url "https://github.com/chris0213/BloomDesk/releases/download/v#{version}/BloomDesk-#{version}-universal.dmg"
  name "BloomDesk"
  desc "透明桌面花艺小组件与花艺工作室"
  homepage "https://github.com/chris0213/BloomDesk"

  depends_on macos: :ventura

  app "BloomDesk.app"

  # 本 App 未做 Apple 公证（个人免费项目）。Homebrew 下载本身不带浏览器隔离，
  # 这里再显式清除一次隔离属性，保证安装后可直接打开。
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/BloomDesk.app"]
  end

  zap trash: [
    "~/Library/Application Support/BloomDesk",
    "~/Library/Preferences/local.bloomdesk.app.plist",
  ]
end
