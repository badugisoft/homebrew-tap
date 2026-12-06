cask "poppage" do
  version "0.5.0"
  sha256 "f754d7299851bc5249c23740fc5600c4b98443c2c8f7ae0fc7b3eecf23796058"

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
