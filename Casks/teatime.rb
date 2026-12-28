cask "teatime" do
  version "1.0.0"
  sha256 "4c2be2a9278279a74d463fb8b41e0315f757fcb70c6881aa30cf51d540110e9b"

  url "https://github.com/OKatrych/Teatime/releases/download/v#{version}/Teatime-#{version}.zip"
  name "Teatime"
  desc "Menu bar app that keeps the computer awake, even with the lid closed"
  homepage "https://github.com/OKatrych/Teatime"

  depends_on macos: :tahoe

  app "Teatime.app"

  # Quitting also restores lid sleep.
  uninstall quit: "dev.olek.Teatime"

  zap delete: "/etc/sudoers.d/teatime",
      trash:  "~/Library/Preferences/dev.olek.Teatime.plist"
end
