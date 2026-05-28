class Tlbridge < Formula
  desc "TeamLaw Local Bridge — connects TeamLaw AI to local LLMs on networked machines (Ollama, LM Studio)"
  homepage "https://teamlaw.ai"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://bridge.teamlaw.ai/TLbridge-macos-arm64"
      sha256 "FILL_IN_SHA256_FOR_MACOS_ARM64"
    else
      url "https://bridge.teamlaw.ai/TLbridge-macos-x64"
      sha256 "FILL_IN_SHA256_FOR_MACOS_X64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://bridge.teamlaw.ai/TLbridge-linux-arm64"
      sha256 "FILL_IN_SHA256_FOR_LINUX_ARM64"
    else
      url "https://bridge.teamlaw.ai/TLbridge-linux-x64"
      sha256 "FILL_IN_SHA256_FOR_LINUX_X64"
    end
  end

  def install
    bin.install Dir["TLbridge-*"].first => "tlbridge"
  end

  test do
    assert_match "TeamLaw", shell_output("#{bin}/tlbridge --help 2>&1", 0)
  end
end
