# The Homebrew cask, kept in the tap as Casks/plugged.rb. The release
# workflow's homebrew job fills in the version and both checksums on every
# release; this copy is the template it starts from.
cask "plugged" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.1"
  sha256 arm:   "e261fa4abae198ddd536493ad8e3c9e90e6ceba8916dfc03ca4bbaa0e157e28b",
         intel: "1e1c45715802a9e632632f97077d1bfe34cd95b4b952ad993076d403a5cd5f41"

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
