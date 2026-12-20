cask "nauterm-rs" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.9"
  sha256 arm:   "1f55b8e0423afdc2f0536e02139cb1c93be5409b901f86ced6e792f9db82db67",
         intel: "6a59ca5a6c49d1e1a2a784b582ce5b869a8b8e36f04ee1e416fb00d078dbeebb"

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
