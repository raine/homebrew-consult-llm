class ConsultLlm < Formula
  desc "CLI for consulting LLMs from agent workflows"
  homepage "https://github.com/raine/consult-llm"
  version "3.0.41"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/consult-llm/releases/download/v3.0.41/consult-llm-darwin-arm64.tar.gz"
      sha256 "3279898b763447dc19d73a1fbb7524e9d6182159bcd0c9cd8821b56387e24ac6"
    else
      url "https://github.com/raine/consult-llm/releases/download/v3.0.41/consult-llm-darwin-x64.tar.gz"
      sha256 "beba6da168c0e1df363431f4c963329fe02735221f08b902cd8dc5b28f3051aa"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/consult-llm/releases/download/v3.0.41/consult-llm-linux-arm64.tar.gz"
      sha256 "4b8f576c9bfa9eb7e051f1732743525614fea744337dfba292b77ad9c82ab306"
    else
      url "https://github.com/raine/consult-llm/releases/download/v3.0.41/consult-llm-linux-x64.tar.gz"
      sha256 "adb83b98b5e242ec0eb8ca9725af754678fb9ad7fb4f728ea548746c73219965"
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
