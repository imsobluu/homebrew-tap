cask "deploydeck" do
  version "0.1.0"
  sha256 "17a3d14ce367a78f0d358fd66a5d732632cc9a0af0dfd52a62d1fa0375a35735"

  url "https://github.com/imsobluu/deploydeck/releases/download/v#{version}/DeployDeck-#{version}-macos-universal.dmg"
  name "DeployDeck"
  desc "Native macOS app and menu bar utility for tracking local deployments"
  homepage "https://github.com/imsobluu/deploydeck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "DeployDeck.app"
  binary "#{appdir}/DeployDeck.app/Contents/MacOS/deploydeck"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/DeployDeck.app"]
  end

  zap trash: [
    "~/Library/Application Support/DeployDeck",
    "~/Library/LaunchAgents/com.deploydeck.app.plist",
  ]
end
