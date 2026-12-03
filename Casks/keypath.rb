cask "keypath" do
  version "1.5.0"
  sha256 "1025e7832acae2ea08f65a54a898fd3a8c87832bf3e46068b7324515755f5bbf"

  url "https://github.com/malpern-labs/KeyPath/releases/download/v#{version}/KeyPath-#{version}.dmg"
  name "KeyPath"
  desc "Keyboard remapping for macOS powered by Kanata. Keys that do more."
  homepage "https://keypath-app.com"

  depends_on macos: ">= :golden_gate"
  depends_on arch: :arm64

  app "KeyPath.app"

  zap trash: [
    "~/.config/keypath",
    "~/Library/Logs/KeyPath",
    "~/Library/Preferences/com.keypath.KeyPath.plist",
  ]
end
