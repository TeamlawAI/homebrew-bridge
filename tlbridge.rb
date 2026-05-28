class Tlbridge < Formula
  desc "TeamLaw Local Bridge — connects TeamLaw AI to local LLMs on networked machines (Ollama, LM Studio)"
  homepage "https://teamlaw.ai"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dashboard.teamlaw.ai/download/TLbridge-macos-arm64"
      sha256 "894a8f05a27edcafad79f69160bd070caa6193486841f17dd0eac8a79ee27327"
    else
      url "https://dashboard.teamlaw.ai/download/TLbridge-macos-x64"
      sha256 "1d2676c457747224ba3b13376882d772b5478e08b160e46c6fe94e63554bdb30"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dashboard.teamlaw.ai/download/TLbridge-linux-arm64"
      sha256 "ef2d3e943344c963d66a8bcd7f9693fa00cfb9a5cccae01107e9144860aac368"
    else
      url "https://dashboard.teamlaw.ai/download/TLbridge-linux-x64"
      sha256 "fc4d6cb8c75052bb3668664381bb6a7db49b08e4978177adc17abdf17a633359"
    end
  end

  def install
    bin.install Dir["TLbridge-*"].first => "tlbridge"
  end

  test do
    assert_match "TeamLaw", shell_output("#{bin}/tlbridge --help 2>&1", 0)
  end
end
