cask "keypath" do
  version "1.5.1"
  sha256 "4e420603dc40526b1b85fece8d06c6676fa31d80c65424d8998e6e8810e0b0a4"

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
