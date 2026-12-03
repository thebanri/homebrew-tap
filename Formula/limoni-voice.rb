class LimoniVoice < Formula
  desc "Terminal-native, end-to-end encrypted P2P voice chat and screen sharing"
  homepage "https://github.com/thebanri/limoni-voice"
  version "1.18.3"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.3/limoni-voice_v1.18.3_darwin_arm64.tar.gz"
      sha256 "a3c6766c8ad87d20227907af3eadf5bdfbf5c9fe0c0e45d88dd5e3c57d8e1342"
    end
    on_intel do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.3/limoni-voice_v1.18.3_darwin_amd64.tar.gz"
      sha256 "607d3ab78d2abc30df90973900dbc644dcdfb9c146240c17df1afc49df636ca8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.3/limoni-voice_v1.18.3_linux_arm64.tar.gz"
      sha256 "19613b9b901f8966566035e0e89eb616e9e531693d6c6e1c0640c0b9c34760f3"
    end
    on_intel do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.3/limoni-voice_v1.18.3_linux_amd64.tar.gz"
      sha256 "9430fe1009e45decfc6ffdd34f28484dd43d6e386262af743b1c1a64c2f8b883"
    end
  end

  def install
    bin.install "limoni-voice"
  end

  def caveats
    <<~TEXT
      Screen sharing needs ffmpeg and mpv:
        brew install ffmpeg mpv
      On macOS the cask installs Limoni Voice.app instead, which also opens limoni://
      invite links; it includes this command, so use one or the other:
        brew uninstall limoni-voice && brew install --cask thebanri/tap/limoni-voice-app
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/limoni-voice --version")
  end
end
