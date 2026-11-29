class Veri < Formula
  desc "Web search, Markdown extraction, and cited answers (CLI, MCP, Agent Skill)"
  homepage "https://github.com/maybk/veri"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-darwin-arm64.tar.gz"
      sha256 "9f6b5e47296530b1ad144a5bfa491746a7b110f1704fd879573209f4d884930d"
    end

    on_intel do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-darwin-amd64.tar.gz"
      sha256 "d983244f99085f1b073e36021ae4f946b1b1e26650558fe7a86917b473556cf2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-linux-arm64.tar.gz"
      sha256 "660b887abcad2d79233423187dd307abe6721011acf68445f8382a16a0667762"
    end

    on_intel do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-linux-amd64.tar.gz"
      sha256 "f315a7c5d884a0aa20aaf321d6a8e76050a8c4a6bff432b804ff23f4abd7cbbb"
    end
  end

  def install
    bin.install "veri"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veri version")
  end
end
