cask "librikit" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.4"
  sha256 arm:          "f14149aa1b3728825224c8d386fd705ee85bb8e6a9ac70344019a004efb4af00",
         intel:        "92be08c38404087e43dce991839db4e7b205c30948c192e90117c3077c275a3a",
         arm64_linux:  "9c137445bbd115784101471425e638b6d6df880f4a4e4fe669cf1ddaa81e6b19",
         x86_64_linux: "2471619f5f08855632b22e5d1a86bb772fae86167373c83dc49f9cc1201b0ecf"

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
