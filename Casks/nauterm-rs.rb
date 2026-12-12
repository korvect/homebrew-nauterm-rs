cask "nauterm-rs" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.7"
  sha256 arm:   "9bce67ac8d666ed9eb0a3adb83f495ad4a8c82aaebca8630901ccb55145209e8",
         intel: "3bfc3ce4ceda56c13a5ca1312f7cbbcd580fa5a9fdc8bfd50de862961d95f1f5"

  url "https://github.com/korvect/nauterm/releases/download/v#{version}/Nauterm-RS-#{version}-macos-#{arch}.app.zip"
  name "Nauterm RS"
  desc "Cross-platform terminal and remote access workspace built with Rust and GPUI"
  homepage "https://github.com/korvect/nauterm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Nauterm RS.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-cr", "{{appdir}}/Nauterm RS.app"]
  end

  zap trash: [
    "~/Library/Application Support/Nauterm RS",
    "~/Library/Caches/com.korvect.nauterm.rs",
    "~/Library/Preferences/com.korvect.nauterm.rs.plist",
    "~/Library/Saved Application State/com.korvect.nauterm.rs.savedState",
  ]
end
