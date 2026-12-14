cask "gtv-remote" do
  version "1.1.1"
  sha256 "a0f530a6b5dfc1f3a11ffc760dd6df7dcaa1c43580e8413c0919c5a7802b211e"

  url "https://github.com/badugisoft/gtv-remote/releases/download/v#{version}/GTV-Remote-v#{version}.zip"
  name "GTV Remote"
  desc "Native macOS remote control & quick launcher for Google TV / Android TV"
  homepage "https://github.com/badugisoft/gtv-remote"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "GTV Remote.app"

  zap trash: [
    "~/Library/Caches/com.badugisoft.gtvremote",
    "~/Library/Preferences/com.badugisoft.gtvremote.plist",
    "~/Library/Application Support/com.badugisoft.gtvremote",
  ]
end
