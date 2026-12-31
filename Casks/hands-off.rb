cask "hands-off" do
  version "1.6.1"
  sha256 "26075c6ba986dded849bb7b8746b30e4e3814d248bdb9c3d9e157035ed505a38"

  url "https://github.com/benskaa/hands-off/releases/download/v#{version}/Hands-Off.zip"
  name "Hands Off"
  desc "Menu bar note and fake login screen that keep people away from your Mac"
  homepage "https://github.com/benskaa/hands-off"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Hands Off.app"

  # The app is not notarized by Apple, so macOS would block the first launch. Installing it with
  # brew is a choice to trust this tap, so the block is lifted here. The code is the same as the
  # source on GitHub, and the zip is checked against the sha256 above.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Hands Off.app"],
                   must_succeed: false
  end

  zap trash: "~/Library/Preferences/local.handsoff.note.plist"
end
