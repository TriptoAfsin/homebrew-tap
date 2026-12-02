# The Homebrew cask, kept in the tap as Casks/plugged.rb. The tap's Update
# workflow fills in the version and both checksums for each release, installs
# the result on Apple silicon and Intel runners, and commits it only if the
# app installs, opens its command line and has no quarantine flag left. This
# copy is the template it starts from (read from the release's tag).
cask "plugged" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.8.2"
  sha256 arm:   "9e59fe5645a8a7f3bcb3f035b2d52a6fcec1004414a33db625a2e10d8c8092aa",
         intel: "a9f54cd7b69702bff9a40ea72fd6c9610e97e2560d0ad831dc7107472905a1b8"

  url "https://github.com/TriptoAfsin/plugged/releases/download/v#{version}/Plugged_#{version}_#{arch}.dmg"
  name "Plugged"
  desc "See what's plugged in, how it's connected, and whether it runs at full speed"
  homepage "https://github.com/TriptoAfsin/plugged"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Plugged.app"
  binary "#{appdir}/Plugged.app/Contents/MacOS/plugged"

  # The app is ad-hoc signed but not notarised yet, so Gatekeeper reports a
  # quarantined copy as damaged. Remove only the quarantine flag (the
  # signature and every other attribute stay); a missing flag isn't an error.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Plugged.app"],
        must_succeed: false,
        print_stderr: false
  end

  # Upgrades and uninstalls quit a running copy first.
  uninstall quit: "io.github.TriptoAfsin.Plugged"

  zap trash: [
    "~/Library/Application Support/io.github.TriptoAfsin.Plugged",
    "~/Library/Caches/io.github.TriptoAfsin.Plugged",
    "~/Library/Preferences/io.github.TriptoAfsin.Plugged.plist",
    "~/Library/Saved Application State/io.github.TriptoAfsin.Plugged.savedState",
  ]

  caveats <<~EOS
    Plugged is ad-hoc signed but not notarised by Apple yet. This cask removes
    macOS's quarantine flag after installing, so Plugged opens normally.
    The command line is on your PATH as `plugged` (try `plugged list`).
  EOS
end
