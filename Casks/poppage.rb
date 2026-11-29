cask "poppage" do
  version "0.2.0"
  sha256 "619280ff5100029b8e8bc43d0fa4f2387ff9109055033c9875499de55d2c7b36"

  url "https://github.com/badugisoft/poppage/releases/download/v#{version}/PopPage-#{version}-macOS.zip"
  name "PopPage"
  desc "Lightweight, Swift-based macOS menu bar application for pinning websites in a popover"
  homepage "https://github.com/badugisoft/poppage"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "PopPage.app"

  zap trash: [
    "~/Library/Preferences/com.badugisoft.poppage.plist",
    "~/Library/Application Support/com.badugisoft.poppage",
  ]
end
