class LimoniVoice < Formula
  desc "Terminal-native, end-to-end encrypted P2P voice chat and screen sharing"
  homepage "https://github.com/thebanri/limoni-voice"
  version "1.18.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.0/limoni-voice_v1.18.0_darwin_arm64.tar.gz"
      sha256 "d4256d44e0aa03cdd133d2793ac391bf2fe69aff12a3e23d1e7bbf144f02eedd"
    end
    on_intel do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.0/limoni-voice_v1.18.0_darwin_amd64.tar.gz"
      sha256 "2db11995c76b7e08bcc99247eac5b7e3a2239945df43c6ec61e4524a9635a548"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.0/limoni-voice_v1.18.0_linux_arm64.tar.gz"
      sha256 "d5b5b7730e100c7a9ff90a98f34a1e72527629e32bf14129b7104909cffaef4a"
    end
    on_intel do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.0/limoni-voice_v1.18.0_linux_amd64.tar.gz"
      sha256 "f2becf82ea56584117a0a80fc5b9098f296f8bea32355f65e0276919bc8e6fe5"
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
