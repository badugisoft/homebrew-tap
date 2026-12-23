cask "antigravity-quota" do
  version "1.5.2"
  sha256 "4fb8ef522eb42e77e549990740afa7e097473205c983695ed2b6e09270f9c7a2"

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
