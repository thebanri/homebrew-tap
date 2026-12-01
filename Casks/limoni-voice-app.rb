cask "limoni-voice-app" do
  arch arm: "arm64", intel: "amd64"

  version "1.18.1"
  sha256 arm:   "b04b9c833c036e992f0d95c4dee6cabc5c91b8273e7b2250f5d85cd42dc0e9f1",
         intel: "7808e0b75cd41356825cff93cddc2782689e7256ea157de9a38bbfb8290107fd"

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
