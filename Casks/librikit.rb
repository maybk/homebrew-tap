cask "librikit" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.2"
  sha256 arm:          "31933fab7f0a62df9897b9bc681b64223559743e46f2401267ce7a3b06b1fdd0",
         intel:        "1cae4d646cf0be98fdea1356b9ab3ab0dea9b306c4261ea0c4cf1a018034b096",
         arm64_linux:  "a0191aa26cd77b02cb7409110946826943f172b946e1e9b1e4f4101b3ca4e98c",
         x86_64_linux: "160c92f5f68ad438b27150c5e1eb79b2a0354a33c82e764343a456f78e5b1d0b"

  on_macos do
    url "https://github.com/maybk/librikit/releases/download/v#{version}/librikit-#{version}-macos-#{arch}.dmg"

    depends_on macos: :ventura

    app "LibriKit.app"

    postflight_steps do
      run "/usr/bin/xattr",
          args:           ["-rd", "com.apple.quarantine", "{{appdir}}/LibriKit.app"],
          writable_paths: ["LibriKit.app"],
          writable_base:  :appdir
    end

    uninstall quit: "com.librikit.app"

    zap trash: [
      "~/.librikit",
      "~/Library/Application Support/com.librikit.app",
      "~/Library/Caches/com.librikit.app",
      "~/Library/Preferences/com.librikit.app.plist",
      "~/Library/Saved Application State/com.librikit.app.savedState",
    ]
  end
  on_linux do
    url "https://github.com/maybk/librikit/releases/download/v#{version}/librikit-#{version}-linux-#{arch}.tar.gz"

    binary "librikit"

    zap trash: "~/.librikit"
  end

  name "LibriKit"
  desc "Desktop workbench for books and long-form text"
  homepage "https://github.com/maybk/librikit"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
