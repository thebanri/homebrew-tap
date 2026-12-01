cask "limoni-voice-app" do
  arch arm: "arm64", intel: "amd64"

  version "1.18.2"
  sha256 arm:   "9287ed2ef7ab0e288ffa4a7eca3859b7820ee034e81238edcb8a5aec4429e4ce",
         intel: "43a60c3e7822abfa783e4244fd825d95497990b713fb610a9c2ec25b88ae5c83"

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
