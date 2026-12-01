class LimoniVoice < Formula
  desc "Terminal-native, end-to-end encrypted P2P voice chat and screen sharing"
  homepage "https://github.com/thebanri/limoni-voice"
  version "1.18.2"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.2/limoni-voice_v1.18.2_darwin_arm64.tar.gz"
      sha256 "6be4080c2f373e986d84dfbd37210c2108249ba2355ee3b5374feb8da906da34"
    end
    on_intel do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.2/limoni-voice_v1.18.2_darwin_amd64.tar.gz"
      sha256 "d61091aa6aa90f40be319a64c98e0c555c7ea20ed924712d6f160c396094a295"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.2/limoni-voice_v1.18.2_linux_arm64.tar.gz"
      sha256 "c1f540034b6c9daee3883f5f26dc136b1a519fa0b280a37fe0c708d6a3482091"
    end
    on_intel do
      url "https://github.com/thebanri/limoni-voice/releases/download/v1.18.2/limoni-voice_v1.18.2_linux_amd64.tar.gz"
      sha256 "161924481f7c75d7c14d3eba3e9f62cf1d5603714e48881de93c0790e341600c"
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
