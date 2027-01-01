# TriptoAfsin's Homebrew tap

Homebrew casks for apps by TriptoAfsin.

```sh
brew install --cask triptoafsin/tap/plugged
brew install --cask triptoafsin/tap/tpad
```

| Cask | App |
|---|---|
| `plugged` | [Plugged](https://github.com/TriptoAfsin/plugged): see what's plugged into your computer, how it's connected, and whether it runs at full speed |
| `tpad` | [tPad](https://github.com/TriptoAfsin/tPad): a fast, light notepad for notes, code and quick thoughts |

`brew upgrade` picks up new releases.

## How the cask stays current

`.github/workflows/update.yml` runs every hour (and right after a Plugged release, when Plugged's `PACKAGES_TOKEN` is set). It fills in the cask template from [`packaging/homebrew/plugged.rb`](https://github.com/TriptoAfsin/plugged/blob/main/packaging/homebrew/plugged.rb) with the latest release's version and checksums, installs it on Apple silicon and Intel runners, and commits it only if the app installs, keeps a valid signature, has no quarantine flag left and runs. Edit the template in the Plugged repo, not `Casks/plugged.rb`.

`update-tpad.yml` does the same for tPad, from [its template](https://github.com/TriptoAfsin/tPad/blob/main/packaging/homebrew/tpad.rb).

Neither app is notarised by Apple yet, so the casks remove macOS's quarantine flag (`com.apple.quarantine`, nothing else) after installing; see each cask's caveats.

GitHub turns off scheduled workflows in a repository with no activity for 60 days. If that happens, re-enable both workflows under Actions.
