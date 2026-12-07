cask "antigravity-quota" do
  version "1.5.1"
  sha256 "a2884343ce85c9974339c0cd8ba8242966dc0c948361f1426f5471a96eecaa44"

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
