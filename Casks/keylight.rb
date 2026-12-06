cask "keylight" do
  version "0.1.0"
  sha256 "5f1e766a8467c1101d9317382eab5ba65bce6387d9d8aaca17f2ad78bf558003"

  url "https://github.com/tednaleid/keylight/releases/download/#{version}/keylight-#{version}.dmg"
  name "Keylight"
  desc "Menubar app and CLI that control Elgato Key Lights as one rig"
  homepage "https://github.com/tednaleid/keylight"

  depends_on macos: :sonoma

  app "Keylight.app"
  binary "#{appdir}/Keylight.app/Contents/Helpers/keylight"

  zap trash: [
    "~/.config/keylight",
    "~/.local/state/keylight",
    "~/Library/Preferences/com.tednaleid.keylight.plist",
  ]
end
