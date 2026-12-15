cask "librikit" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5"
  sha256 arm:          "2e21906151b06eea3cefe94fcb706b3ca27c05a452a860dd68cf887166cb7a8f",
         intel:        "70f771ec2089ba660fd86cdcce66936954afd612f3a7c84c5a2861a50a012f9d",
         arm64_linux:  "96382966224faf35411c758955c5b7195638a0701f772da90240a8435200b697",
         x86_64_linux: "f1f57ae30aa46c9568dc7da5ad768e0c361d66be615075ef68d991051ccd4d46"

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
