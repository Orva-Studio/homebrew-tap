cask "screenbox" do
  version "1.6.0"
  sha256 "97dd9c4be5d3d963d57b036724f2b8905267c16fcd6bbc6b81a01497c6aab9ee"

  url "https://github.com/Orva-Studio/screenbox/releases/download/v#{version}/ScreenBox-#{version}.zip",
      verified: "github.com/Orva-Studio/screenbox/"
  name "ScreenBox"
  desc "Draw highlight boxes on screen while recording or presenting"
  homepage "https://github.com/Orva-Studio/screenbox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ScreenBox.app"

  zap trash: [
    "~/Library/Preferences/local.screenbox.plist",
  ]
end
