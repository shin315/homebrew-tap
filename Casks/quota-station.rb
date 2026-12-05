cask "quota-station" do
  version "1.4.0"
  sha256 "b15bdf31edc16c6ce5c3d4c2d76a821a962513d77ab8efd9374717bf046a04d6"

  url "https://github.com/shin315/quota-station/releases/download/v#{version}/Quota.Station_#{version}_universal.dmg"
  name "Quota Station"
  desc "Menu bar app for Claude Code, Codex and Antigravity quota"
  homepage "https://github.com/shin315/quota-station"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Quota Station.app"

  uninstall quit: "com.shin315.quota-station"

  zap launchctl: "com.shin315.quota-station.rotation",
      trash:     [
        "~/Library/Application Support/com.shin315.quota-station",
        "~/Library/LaunchAgents/com.shin315.quota-station.rotation.plist",
        "~/Library/WebKit/com.shin315.quota-station",
      ]
end
