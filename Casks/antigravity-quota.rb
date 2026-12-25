cask "antigravity-quota" do
  version "1.5.3"
  sha256 "11bd93494587f7c5ddd58895cdb0018fd616ea28ce0fbf1a5dfc073b98fd4a5c"

  url "https://github.com/badugisoft/antigravity-quota/releases/download/v#{version}/Antigravity-Quota-#{version}.zip"
  name "Antigravity Quota"
  desc "Lightweight, real-time macOS menu bar quota monitor & WidgetKit widgets for Google Antigravity"
  homepage "https://github.com/badugisoft/antigravity-quota"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Antigravity Quota.app"

  zap trash: [
    "~/Library/Caches/com.badugisoft.AntigravityQuota",
    "~/Library/Preferences/com.badugisoft.AntigravityQuota.plist",
    "~/Library/Application Support/com.badugisoft.AntigravityQuota",
  ]
end
