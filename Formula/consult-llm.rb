class ConsultLlm < Formula
  desc "CLI for consulting LLMs from agent workflows"
  homepage "https://github.com/raine/consult-llm"
  version "3.0.42"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/consult-llm/releases/download/v3.0.42/consult-llm-darwin-arm64.tar.gz"
      sha256 "81c7a2ab686a6376801addd7ab3d15a963b55df816aa6b96811d2890cee8be1d"
    else
      url "https://github.com/raine/consult-llm/releases/download/v3.0.42/consult-llm-darwin-x64.tar.gz"
      sha256 "17c89f391ca224e89bfee131466111e591a95dac0c366a67709e9d9bbdc87795"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/consult-llm/releases/download/v3.0.42/consult-llm-linux-arm64.tar.gz"
      sha256 "aa1eb7ed478d7823c44d7a48355a420d2b071893918451851fab1ff90d47a55b"
    else
      url "https://github.com/raine/consult-llm/releases/download/v3.0.42/consult-llm-linux-x64.tar.gz"
      sha256 "0868b68db4d8d117ff285c8f61e44bca6ca4671ba97e660893bf4fb19b8d1522"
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
