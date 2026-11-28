cask "nauterm-rs" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.1"
  sha256 arm:   "81b5b47cea7db7f4fd683ee0041aca293bdd5f732631caf1d945689d095ff2cd",
         intel: "7bd5b02cd619119b681826675ff819425a76988a0b8903dd9df3ae9a64fb441c"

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
