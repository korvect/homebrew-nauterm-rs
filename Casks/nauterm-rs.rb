cask "nauterm-rs" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "404100f1679f6b5f6a4a88b6c3027df457a837c6d92965f8dcf4331c5dac7d27",
         intel: "1b342b2417ff5e00bcd9a18d4fb305bffae8b3543ab0b64968ce1d889874bef2"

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
