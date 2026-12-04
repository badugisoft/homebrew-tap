cask "antigravity-quota" do
  version "1.5.0"
  sha256 "e9d0737ae4408f48e15e19450ff46529dc7a98f72eea22c007603dbdaee85e16"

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
