cask "zerog" do
  version "1.2.4"
  sha256 "33dca1f9137f474934b812dd9655151937fb416c31f41fbbe8276e8c2f449401"

  url "https://github.com/reggiesoft-labs/zerog/releases/download/v#{version}/ZeroG_#{version}_universal.dmg"
  name "ZeroG"
  desc "Seamless mouse and keyboard sharing across LAN machines"
  homepage "https://github.com/reggiesoft-labs/zerog"

  app "ZeroG.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ZeroG.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/com.reggiesoft.zerog",
    "~/Library/Caches/com.reggiesoft.zerog",
    "~/Library/Preferences/com.reggiesoft.zerog.plist",
    "~/Library/Saved Application State/com.reggiesoft.zerog.savedState",
  ]
end
