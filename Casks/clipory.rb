cask "clipory" do
  version "2.0.1"

  on_arm do
    sha256 "9acb71913459781f86749ef11de600881599854674acde7ce8af47a1cf4c2766"
    url "https://dl.clipory.app/Clipory-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "28121fa5523cbcee3a7481ebf42047285529046f0dbea495c51cd00c29d89d88"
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
