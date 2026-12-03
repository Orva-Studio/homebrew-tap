cask "screenbox" do
  version "1.8.0"
  sha256 "6f31b07a5aefec153097e3b6dc56796cafa77915ff223e6c68ad2e01006cdd80"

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
