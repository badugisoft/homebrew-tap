cask "gtv-remote" do
  version "1.0.6"
  sha256 "ca8a3f130594bc99be8ca9dceb0d53c7aa0a743174b24caee3b6add685328115"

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
