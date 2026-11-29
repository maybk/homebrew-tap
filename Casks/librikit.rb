cask "librikit" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm:          "2597198c559eb26d4804cc4e361a3896defed84504d80c9744ec1e92b56ed47e",
         intel:        "bc85410633291d47baaba749debfb69689b1e7f224d7b1923fd758785f86bb05",
         arm64_linux:  "67297b2be0b247305c54ecfa79f3ec690b13884c264d7034906fb09005db9d25",
         x86_64_linux: "cec1461fca41eedcbfe11e7e10e37801b15d0dd12cd23385408d60497b2f15f4"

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
