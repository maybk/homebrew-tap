class Veri < Formula
  desc "Web search, Markdown extraction, and cited answers (CLI, MCP, Agent Skill)"
  homepage "https://github.com/maybk/veri"
  version "0.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-darwin-arm64.tar.gz"
      sha256 "e468d36f99bd43ab02ab503beb8778f5cda5e61409cd5c0d3648d0020caeb1b2"
    end

    on_intel do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-darwin-amd64.tar.gz"
      sha256 "4955e18d3e7d7a35986202317c63fc3ee6359e0194b5f622bbe39060add09976"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-linux-arm64.tar.gz"
      sha256 "58735b761689ddd8558c75649e25b4253f8d0b04e48de7554fa1d0c4fc5f3e53"
    end

    on_intel do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-linux-amd64.tar.gz"
      sha256 "f4d64a417dc1ad1537b0205ae92f7faffcd3503a837abf1f1a95f663c27ba3ae"
    end
  end

  def install
    bin.install "veri"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veri version")
  end
end
