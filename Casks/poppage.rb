cask "poppage" do
  version "0.3.0"
  sha256 "e38e9b3a536ddad9f3f0e7c1e50e671f6c023fb616d87feed591fe8cb15e0865"

  url "https://github.com/badugisoft/poppage/releases/download/v#{version}/PopPage-#{version}-macOS.zip"
  name "PopPage"
  desc "Lightweight, Swift-based macOS menu bar application for pinning websites in a popover"
  homepage "https://github.com/badugisoft/poppage"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "PopPage.app"

  zap trash: [
    "~/Library/Caches/com.badugisoft.poppage",
    "~/Library/Preferences/com.badugisoft.poppage.plist",
    "~/Library/Application Support/com.badugisoft.poppage",
  ]
end
