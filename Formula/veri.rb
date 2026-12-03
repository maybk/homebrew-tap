class Veri < Formula
  desc "Web search, Markdown extraction, and cited answers (CLI, MCP, Agent Skill)"
  homepage "https://github.com/maybk/veri"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-darwin-arm64.tar.gz"
      sha256 "c2e3b61171239c428735d614e3e1fd1966cdb82aec862f283f891c4d0d3e7e54"
    end

    on_intel do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-darwin-amd64.tar.gz"
      sha256 "8282dd94f69fcc3ccf178890253fb034c989f90a730464bb974c803937e96b47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-linux-arm64.tar.gz"
      sha256 "c97e7dc9edb0a714a3576d9b273a2ff394f81d99fe51b3861f9f69b5c097d0f4"
    end

    on_intel do
      url "https://github.com/maybk/veri/releases/download/v#{version}/veri-#{version}-linux-amd64.tar.gz"
      sha256 "9e9a90845ecb72998a426b134039e3351273b00f925364fe8ab33d7fc6641836"
    end
  end

  def install
    bin.install "veri"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veri version")
  end
end
