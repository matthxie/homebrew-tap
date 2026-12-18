cask "switchboard-city" do
  version "0.1.5"
  sha256 "e63369e324b0ee8cb92c0d4bd7ba342a9d42cda281ce17c7e3c3fc76673b2a86"

  url "https://github.com/matthxie/switchboard-city/releases/download/v#{version}/SwitchboardCity-#{version}.zip"
  name "Switchboard City"
  desc "Isometric pixel-art village of your team's agent sessions"
  homepage "https://github.com/matthxie/switchboard-city"

  depends_on macos: :ventura

  app "SwitchboardCity.app"

  # The app is ad-hoc signed, not notarized, so clear the quarantine flag.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/SwitchboardCity.app"]
  end

  uninstall quit: "com.matthxie.switchboard-city"

  zap trash: [
    "~/Library/Preferences/com.matthxie.switchboard-city.plist",
    "~/Library/Application Support/SwitchboardCity",
    "~/Library/Caches/com.matthxie.switchboard-city",
    "~/Library/WebKit/com.matthxie.switchboard-city",
    "~/Library/Saved Application State/com.matthxie.switchboard-city.savedState",
  ]
end
