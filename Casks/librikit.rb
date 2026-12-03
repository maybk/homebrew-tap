cask "librikit" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.3"
  sha256 arm:          "423ed73c1eaf86084597a04a6a65e9322424ae3f43f03f23f8dc3b666536aaa6",
         intel:        "f838cdc99d1be74e36783d5ae12bedda83675823fd1a6e7206a3052f36f3e30c",
         arm64_linux:  "4719a6c7ea0a8eaf874b9fe7a10a73d9f888c8b5166cb4a26af618067592cf81",
         x86_64_linux: "1115206c741e156ce748054cf15bc01bfe4e50eeba5fa52ef7a72c711a0a0ef5"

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
