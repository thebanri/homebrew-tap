class LimoniVoice < Formula
  desc "Terminal-native, end-to-end encrypted P2P voice chat and screen sharing"
  homepage "https://github.com/thebanri/limoni-voice"
  version "1.18.1"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.1/limoni-voice_v1.18.1_darwin_arm64.tar.gz"
      sha256 "ddb808d169fc483ad733b1101ce4dc774973bcb550a62692c2e7a262a2e5ad16"
    end
    on_intel do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.1/limoni-voice_v1.18.1_darwin_amd64.tar.gz"
      sha256 "3a77740a35bc4a4719204b47e683613e586f4b8e77212a967d7d0c9dd0fefd9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.1/limoni-voice_v1.18.1_linux_arm64.tar.gz"
      sha256 "4c4bd70438677f57696d19cd027a03c6494569c5d26ae70ec2f66ce89997115b"
    end
    on_intel do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.1/limoni-voice_v1.18.1_linux_amd64.tar.gz"
      sha256 "b22a7838058046c7f3348e8c743a665798ea3e0f7d3b54851e14bb217195ee77"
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
