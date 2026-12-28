cask "nauterm-rs" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.10"
  sha256 arm:   "fe2d015db1d2169d8fdbe40dd39b0ae6b648b743b2077a8d87e595be5e4d7d19",
         intel: "fae8fb19f465ec59ddb38686ba517e17aeb47965b44ac4d2c8f5733efd85d28d"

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
