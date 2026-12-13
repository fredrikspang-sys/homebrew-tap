cask "nightdeck" do
  version "1.3.0"
  sha256 "01bbbd0a396028c74710afac6d0019aa5ec83b09246ec1cbbce5c4575d8ca6d2"

  url "https://github.com/fredrikspang-sys/nightdeck/releases/download/v#{version}/Nightdeck-#{version}-macOS.zip"
  name "Nightdeck"
  desc "BluOS music player"
  homepage "https://github.com/fredrikspang-sys/nightdeck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Nightdeck.app"

  zap trash: [
    "~/Library/Application Support/no.spang.nightdeck",
    "~/Library/Caches/no.spang.nightdeck",
    "~/Library/HTTPStorages/no.spang.nightdeck",
    "~/Library/Preferences/no.spang.nightdeck.plist",
    "~/Library/Saved Application State/no.spang.nightdeck.savedState",
  ]

  caveats <<~EOS
    Nightdeck is ad-hoc signed and not notarized, so macOS may block it the first
    time. Right-click Nightdeck.app and choose Open, then confirm. On newer macOS
    versions you may need to allow it under System Settings > Privacy & Security.
    You can also remove the quarantine flag:

      xattr -dr com.apple.quarantine #{appdir}/Nightdeck.app
  EOS
end
