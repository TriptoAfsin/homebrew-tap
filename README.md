# TriptoAfsin's Homebrew tap

Homebrew casks for apps by TriptoAfsin.

```sh
brew install --cask triptoafsin/tap/plugged
```

| Cask | App |
|---|---|
| `plugged` | [Plugged](https://github.com/TriptoAfsin/plugged): see what's plugged into your computer, how it's connected, and whether it runs at full speed |

`brew upgrade` picks up new releases.

## How the cask stays current

`.github/workflows/update.yml` runs every hour (and right after a Plugged release, when Plugged's `PACKAGES_TOKEN` is set). It fills in the cask template from [`packaging/homebrew/plugged.rb`](https://github.com/TriptoAfsin/plugged/blob/main/packaging/homebrew/plugged.rb) with the latest release's version and checksums, installs it on Apple silicon and Intel runners, and commits it only if the app installs, keeps a valid signature, has no quarantine flag left and runs. Edit the template in the Plugged repo, not `Casks/plugged.rb`.

Plugged isn't notarised by Apple yet, so the cask removes macOS's quarantine flag (`com.apple.quarantine`, nothing else) after installing; see the cask's caveats.

GitHub turns off scheduled workflows in a repository with no activity for 60 days. If that happens, re-enable Update under Actions.
