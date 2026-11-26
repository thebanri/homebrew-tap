cask "limoni-voice-app" do
  arch arm: "arm64", intel: "amd64"

  version "1.17.11"
  sha256 arm:   "265086071cbf8115f59d57c6fc4ccf5258eddd228ecc161b0f28cf7e11e32a2c",
         intel: "c8d12053c30f35bd4e3e894ce35873e1c416cf8cc5ead73c42ab235d54d77eab"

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
