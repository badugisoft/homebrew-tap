cask "gtv-remote" do
  version "1.1.0"
  sha256 "ed1ea6ceb4bc179d8cfa380aa0fd5c06d6fe3a138e20a390555201779d9ebf6f"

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
