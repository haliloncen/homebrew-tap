cask "zembil" do
  version "1.0.0"
  sha256 "c3cb8b80798fbcb41a8336a1ba114d613f5ce8897748d15ec3041403bbd7956c"

  url "https://github.com/haliloncen/zembil/releases/download/v#{version}/Zembil-#{version}.dmg"
  name "Zembil"
  desc "Drop-down terminal that lives in the notch"
  homepage "https://zembil.halil.works/"

  livecheck do
    url "https://zembil.halil.works/appcast.xml"
    strategy :sparkle, &:short_version
  end

  # Zembil updates itself (Sparkle); brew upgrade leaves it alone unless --greedy.
  auto_updates true
  # bundle.sh builds for the host's architecture only: Apple silicon.
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Zembil.app"

  zap trash: [
    "~/Library/Application Support/Zembil",
    "~/Library/Caches/works.halil.zembil",
    "~/Library/HTTPStorages/works.halil.zembil",
    "~/Library/Logs/Zembil",
    "~/Library/Preferences/works.halil.zembil.plist",
    "~/Library/Saved Application State/works.halil.zembil.savedState",
  ]
end
