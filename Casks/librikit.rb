cask "librikit" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.1"
  sha256 arm:          "c34f29138fa0b7c5b580c60f9a6170ef46060ece2764eb8865fed5d33ce95a5c",
         intel:        "f768f5c4bb8c472ccf8cafeaa18ae7b9a8ddbf9ea886a85b54166ee4cb3899bd",
         arm64_linux:  "e2eb08029be71b82b4fa8dc768bd49e3d09994c111db0f9e73f78807810ef1bc",
         x86_64_linux: "d2380af4f954b32a7a3ec9d15f9aa47720ddf8cb2bea404cc7e295f4b03c3ac0"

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
