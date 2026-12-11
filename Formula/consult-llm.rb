class ConsultLlm < Formula
  desc "CLI for consulting LLMs from agent workflows"
  homepage "https://github.com/raine/consult-llm"
  version "3.0.43"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/consult-llm/releases/download/v3.0.43/consult-llm-darwin-arm64.tar.gz"
      sha256 "20cba852c341a033060ba8d322fae93501bb676b6810d050e2f482b426d8eac8"
    else
      url "https://github.com/raine/consult-llm/releases/download/v3.0.43/consult-llm-darwin-x64.tar.gz"
      sha256 "9521fb7c22c55070fd307d165273191db33b71c7f2e05f8f5252e94749749780"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/consult-llm/releases/download/v3.0.43/consult-llm-linux-arm64.tar.gz"
      sha256 "b1d0d1d6ba78e13249a1e241b5c82cc20baae0e9163a8030c3ca9909f80b6b31"
    else
      url "https://github.com/raine/consult-llm/releases/download/v3.0.43/consult-llm-linux-x64.tar.gz"
      sha256 "ed0e96dda95a56fa2ada25b7cc236e640bd1a23ac31aad7fb1d1fd496157acc1"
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
