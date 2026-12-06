cask "keylight" do
  version "0.1.1"
  sha256 "951cadc9f16a4c903b1b391cbded8759b71b96508ea8bb6e28c5825e332dc894"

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
