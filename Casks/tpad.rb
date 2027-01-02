# The Homebrew cask. The tap's Update workflow reads this copy, fills in the
# version and both checksums of the latest release, installs it on Apple
# silicon and Intel, and keeps the result as Casks/tpad.rb in the tap.
cask "tpad" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "8efcd7361719d7dd51be1aec8981d2dbf233731e1f72c2fe8cd6593d6e6233aa",
         intel: "cf398fb539bba5edf8c70bcf671ebdfc723c69995692f3d76e5189eb993189f2"

  url "https://github.com/TriptoAfsin/tPad/releases/download/v#{version}/tPad_#{version}_#{arch}.dmg"
  name "tPad"
  desc "Fast, light notepad for notes, code and quick thoughts"
  homepage "https://github.com/TriptoAfsin/tPad"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "tPad.app"

  # Signed on the build machine but not notarised by Apple, so a quarantined
  # copy is refused. This takes off that one flag and nothing else.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/tPad.app"],
        must_succeed: false,
        print_stderr: false
  end

  uninstall quit: "io.github.triptoafsin.tpad"

  # Notes are left alone, even by `--zap`: they are the user's own writing.
  zap trash: [
    "~/Library/Preferences/io.github.triptoafsin.tpad.plist",
    "~/Library/Saved Application State/io.github.triptoafsin.tpad.savedState",
  ]

  caveats <<~EOS
    tPad isn't notarised by Apple yet. This cask removes macOS's quarantine
    flag after installing, so it opens normally.
    Your notes are in ~/Library/Application Support/tPad and stay there when
    you uninstall.
  EOS
end
