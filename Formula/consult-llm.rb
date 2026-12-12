class ConsultLlm < Formula
  desc "CLI for consulting LLMs from agent workflows"
  homepage "https://github.com/raine/consult-llm"
  version "3.0.44"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/consult-llm/releases/download/v3.0.44/consult-llm-darwin-arm64.tar.gz"
      sha256 "9ce0d5eb51df3ac093f5991316f270519b6a8707b53898703ea4e4e8f4b50d85"
    else
      url "https://github.com/raine/consult-llm/releases/download/v3.0.44/consult-llm-darwin-x64.tar.gz"
      sha256 "27b59ca1abce8f7e63561339fde2f2e356dc45fcadeba18f610eee43ff1c3f01"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/consult-llm/releases/download/v3.0.44/consult-llm-linux-arm64.tar.gz"
      sha256 "ee6a91b40a23dea973984f53bc1597aa71bb93c7e1207c109bf458ce30d5cc8a"
    else
      url "https://github.com/raine/consult-llm/releases/download/v3.0.44/consult-llm-linux-x64.tar.gz"
      sha256 "3dde11e46c77e4aace9ebb9dc9f691fee9d453ecc3c34c5754836ca052d5947f"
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
