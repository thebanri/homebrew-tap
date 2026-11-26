class LimoniVoice < Formula
  desc "Terminal-native, end-to-end encrypted P2P voice chat and screen sharing"
  homepage "https://github.com/thebanri/limoni-voice"
  version "1.17.11"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.17.11/limoni-voice_v1.17.11_darwin_arm64.tar.gz"
      sha256 "e41c30b89fb8684e5bfb965efc94c292ed5bc3348566b3c04ddeb3fa75438d2a"
    end
    on_intel do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.17.11/limoni-voice_v1.17.11_darwin_amd64.tar.gz"
      sha256 "a1a9f7a439c468b2b9f60eb1ded1e5c5231580706f858d0e8c59a16fc9353806"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.17.11/limoni-voice_v1.17.11_linux_arm64.tar.gz"
      sha256 "a7048638551a60556d46d4d1a334bb13b17b085681210e13fdec146945aaa8c0"
    end
    on_intel do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.17.11/limoni-voice_v1.17.11_linux_amd64.tar.gz"
      sha256 "2409de37f1f88127e2ba79b4a1ee3933e6089b15804380065c0a1b6c9947512a"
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
