cask "antigravity-quota" do
  version "1.4.1"
  sha256 "6b2a50c43ab4a2ab014e29ae471152b2076824c09020ed22e1005d6f2780ae65"

  url "https://github.com/badugisoft/antigravity-quota/releases/download/v#{version}/Antigravity-Quota-#{version}.zip"
  name "Antigravity Quota"
  desc "Lightweight, real-time macOS menu bar quota monitor & WidgetKit widgets for Google Antigravity"
  homepage "https://github.com/badugisoft/antigravity-quota"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Antigravity Quota.app"

  zap trash: [
    "~/Library/Preferences/com.badugisoft.AntigravityQuota.plist",
    "~/Library/Application Support/com.badugisoft.AntigravityQuota",
  ]
end
