class Veri < Formula
  desc "Web search, Markdown extraction, and cited answers (CLI, MCP, Agent Skill)"
  homepage "https://github.com/maybk/veri"
  version "0.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-darwin-arm64.tar.gz"
      sha256 "a9ef941a96cdc2695fd4fb6356527dd00a9e8dbac35e6bbcc41eaedf96a43baa"
    end

    on_intel do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-darwin-amd64.tar.gz"
      sha256 "9a138c57c2c6a8ebd471c18d2e228a3b2301f9945bbd2321fda910f88170279d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-linux-arm64.tar.gz"
      sha256 "ea5eae0b8eb018391e19daf6c34b3505b736739b7b21dbd29c38ce3be43a8d2e"
    end

    on_intel do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-linux-amd64.tar.gz"
      sha256 "8757e31524afd41b4ca1f2565b730fb4adc8913200b7146adda468bc64aec52d"
    end
  end

  def install
    bin.install "veri"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veri version")
  end
end
