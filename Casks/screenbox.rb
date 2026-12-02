cask "screenbox" do
  version "1.7.0"
  sha256 "f830f4ce8684758ea81d7e534f5ac31e1b936d5b8028329a9e4f34a8206f6d26"

  url "https://github.com/Orva-Studio/screenbox/releases/download/v#{version}/ScreenBox-#{version}.zip",
      verified: "github.com/Orva-Studio/screenbox/"
  name "ScreenBox"
  desc "Draw highlight boxes on screen while recording or presenting"
  homepage "https://github.com/Orva-Studio/screenbox"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "ScreenBox.app"

  zap trash: [
    "~/Library/Preferences/local.screenbox.plist",
  ]
end
