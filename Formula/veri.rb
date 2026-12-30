class Veri < Formula
  desc "Web search, Markdown extraction, and cited answers (CLI, MCP, Agent Skill)"
  homepage "https://github.com/maybk/veri"
  version "0.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-darwin-arm64.tar.gz"
      sha256 "a948889a50065c4ad11dfe2f0f7d880c1c34297f3ed103296dddd5186f33cf50"
    end

    on_intel do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-darwin-amd64.tar.gz"
      sha256 "ab8de3008c5461af772804c4ae17a068f369aea0606f241e691c957e4f8292aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-linux-arm64.tar.gz"
      sha256 "f8dc505792b4bd66fc1b0607c8f1203c9f1cbfea73989b49f63d04e597bc8688"
    end

    on_intel do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-linux-amd64.tar.gz"
      sha256 "8c380daadaf4a5a17a54ab2181c710a7c85d7b69f781003c29297d6cc8ad0538"
    end
  end

  def install
    bin.install "veri"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veri version")
  end
end
