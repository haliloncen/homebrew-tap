cask "dikiz" do
  version "1.1.0"
  sha256 "b9bc9944b7d0f84249915ae33af555eefcdd05ed3e69fb1cd5f6d2e1903aee0d"

  url "https://github.com/haliloncen/dikiz/releases/download/v#{version}/Dikiz-#{version}.dmg"
  name "Dikiz"
  desc "Quick Look previews and thumbnails for files the system does not show"
  homepage "https://dikiz.halil.works/"

  livecheck do
    url "https://dikiz.halil.works/appcast.xml"
    strategy :sparkle, &:short_version
  end

  # Dikiz updates itself (Sparkle); brew upgrade leaves it alone unless --greedy.
  auto_updates true
  # Built for Apple silicon only, macOS 26 and later.
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Dikiz.app"

  # The extensions are sandboxed: each has its own container and Application Scripts folder, named after its id under
  # the app's. The settings live in the App Group's container; macOS gives the group (team prefix) an Application
  # Scripts folder of its own too.
  # The 3D switch (Settings → General, on by default) hands STL, OBJ and PLY to Dikiz by turning Apple's own 3D
  # preview off for the user (`pluginkit -e ignore`), and macOS keeps that after the app is gone: the zap gives it
  # back. Not in `uninstall`: Homebrew runs those directives on `brew upgrade` and `brew reinstall` as well, and
  # Dikiz turns its switch off for good when it finds Apple's preview on again.
  zap script: {
        executable:   "/usr/bin/pluginkit",
        args:         ["-e", "default", "-i", "com.apple.HydraQLPreviewExtension"],
        must_succeed: false,
      },
      trash:  [
        "~/Library/Application Scripts/3XSUL2TZW6.works.halil.dikiz",
        "~/Library/Application Scripts/works.halil.dikiz.*",
        "~/Library/Caches/works.halil.dikiz",
        "~/Library/Containers/works.halil.dikiz.*",
        "~/Library/Group Containers/3XSUL2TZW6.works.halil.dikiz",
        "~/Library/HTTPStorages/works.halil.dikiz",
        "~/Library/Preferences/works.halil.dikiz.plist",
        "~/Library/Saved Application State/works.halil.dikiz.savedState",
      ]
end
