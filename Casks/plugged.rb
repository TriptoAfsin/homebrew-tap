# The Homebrew cask, kept in the tap as Casks/plugged.rb. The release
# workflow's homebrew job fills in the version and both checksums on every
# release; this copy is the template it starts from.
cask "plugged" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "614169a1491cf48b5a5d4f3b44276d1eb07ed5128fdbdf85d7f03fceb029678c",
         intel: "a54d1e583e5fafc5a35c70584e96cbbf3a6fd5e210eda4d8c70ede9357480d27"

  url "https://github.com/TriptoAfsin/plugged/releases/download/v#{version}/Plugged_#{version}_#{arch}.dmg"
  name "Plugged"
  desc "See what's plugged in, how it's connected, and whether it runs at full speed"
  homepage "https://github.com/TriptoAfsin/plugged"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Plugged.app"
  binary "#{appdir}/Plugged.app/Contents/MacOS/plugged"

  # The app is ad-hoc signed but not notarised yet; without this, macOS
  # reports it as damaged.
  postflight do
    system_command "/usr/bin/xattr", args: ["-cr", "#{appdir}/Plugged.app"]
  end

  zap trash: [
    "~/Library/Application Support/io.github.TriptoAfsin.Plugged",
    "~/Library/Caches/io.github.TriptoAfsin.Plugged",
    "~/Library/Preferences/io.github.TriptoAfsin.Plugged.plist",
    "~/Library/Saved Application State/io.github.TriptoAfsin.Plugged.savedState",
  ]

  caveats <<~EOS
    Plugged is not notarised by Apple yet. This cask clears the quarantine
    flag after install so the app opens normally.
  EOS
end
