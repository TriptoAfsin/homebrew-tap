# The Homebrew cask. The tap's Update workflow reads this copy, fills in the
# version and both checksums of the latest release, installs it on Apple
# silicon and Intel, and keeps the result as Casks/tpad.rb in the tap.
cask "tpad" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "1d03bc50662892fc1bffff879e9048fc85bd904f46d9693767fa5bf9f0663615",
         intel: "167be8add35f2fc8031c7ebf988f41ec2f16be63b1354aa8b9aaf4e7a95d4cd2"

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
