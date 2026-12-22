class ConsultLlm < Formula
  desc "CLI for consulting LLMs from agent workflows"
  homepage "https://github.com/raine/consult-llm"
  version "3.0.45"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/consult-llm/releases/download/v3.0.45/consult-llm-darwin-arm64.tar.gz"
      sha256 "f6ec3e730c031ac2c65013b8900947b033fcfc34224542508e72e076f3168472"
    else
      url "https://github.com/raine/consult-llm/releases/download/v3.0.45/consult-llm-darwin-x64.tar.gz"
      sha256 "2a2c9af74da2bcbd90520f71544ab27cb7f475ef2dec5cf42a808d7d4743025d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/consult-llm/releases/download/v3.0.45/consult-llm-linux-arm64.tar.gz"
      sha256 "f14109f122e0b55a6c7020946b3a12d8b93ce4747bbfc4f08e350857aec55f06"
    else
      url "https://github.com/raine/consult-llm/releases/download/v3.0.45/consult-llm-linux-x64.tar.gz"
      sha256 "4816ce50bf4ffe8c5e5d529e618c458c40fc2c0746124accc7f461034c6c8f28"
    end
  end

  def install
    bin.install "consult-llm"
    bin.install "consult-llm-monitor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/consult-llm --version")
  end
end
