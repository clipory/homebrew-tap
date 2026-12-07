cask "clipory" do
  version "2.0.0"

  on_arm do
    sha256 "efc23e8c24165e1ae9d0a9a2616026ee3ecf0f034f79922556e250abe41625b5"
    url "https://dl.clipory.app/Clipory-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "d13627948b639f24e6fd89345beeeb036a435d5d7bdb37ca0a02e664a4c6896c"
    url "https://dl.clipory.app/Clipory-#{version}.dmg"
  end
  name "Clipory"
  desc "Fast, keyboard-first clipboard manager"
  homepage "https://clipory.app/"

  # Version is read from the Sparkle appcast that powers the app's own auto-updates.
  livecheck do
    url "https://dl.clipory.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true          # Sparkle delivers updates in-app; keep brew out of its way
  depends_on macos: :sonoma  # macOS 14.0+, matching MACOSX_DEPLOYMENT_TARGET

  app "Clipory.app"

  # `brew uninstall --zap` wipes local app data. The Pro license lives in the macOS
  # Keychain and is intentionally NOT listed here, so a zap never destroys it.
  zap trash: [
    "~/Library/Application Support/Clipory",
    "~/Library/Caches/app.clipory.Clipory",
    "~/Library/HTTPStorages/app.clipory.Clipory",
    "~/Library/Preferences/app.clipory.Clipory.plist",
    "~/Library/Saved Application State/app.clipory.Clipory.savedState",
  ]
end
