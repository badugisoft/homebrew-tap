cask "gtv-remote" do
  version "1.1.2"
  sha256 "951d82315045dc586d420e095a9e72c3a544f7ae92f57c733d9f7f53597fae78"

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
