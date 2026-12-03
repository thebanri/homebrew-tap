cask "limoni-voice-app" do
  arch arm: "arm64", intel: "amd64"

  version "1.18.3"
  sha256 arm:   "c309eb27d24b5dcce197b59534241d1f5674c702e046fb33e9d1698db6d79f03",
         intel: "fde0d6fc84864e0158495019943d291fa977ad0b74e30c25a1545ba8c7bcf808"

  url "https://github.com/thebanri/limoni-voice/releases/download/v#{version}/Limoni-Voice_v#{version}_macOS_#{arch}.app.zip"
  name "Limoni Voice"
  desc "Terminal-native, end-to-end encrypted P2P voice chat and screen sharing"
  homepage "https://github.com/thebanri/limoni-voice"

  # The app replaces itself when a new release is out.
  auto_updates true
  depends_on macos: ">= :monterey"

  # Installs the same command as the limoni-voice formula: use one or the other.
  app "Limoni Voice.app"
  binary "#{appdir}/Limoni Voice.app/Contents/MacOS/limoni-voice"

  zap trash: [
    "~/Library/Application Support/limoni-voice",
    "~/Library/Caches/limoni-voice",
    "~/Library/Logs/limoni-voice",
  ]
end
