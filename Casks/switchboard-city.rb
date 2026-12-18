cask "switchboard-city" do
  version "0.1.4"
  sha256 "103362c86a7e273ed5811f2c0625abfc84eb4bdb6f34efe3ea57b426a7376df9"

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
