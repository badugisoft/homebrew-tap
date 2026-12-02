cask "poppage" do
  version "0.4.0"
  sha256 "94160c18434865f5854dc7de45f2d2069ba1ea7cc7adfd6b98cf9cda24d93a62"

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
