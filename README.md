# swigerb/homebrew-tap

Homebrew formula for the [Media Match](https://github.com/swigerb/MediaMatch) command-line tool, `mediamatch`, on macOS (Apple silicon) and Linux (x64).

```sh
brew tap swigerb/tap
brew trust --formula swigerb/tap/mediamatch
brew install swigerb/tap/mediamatch
```

Upgrade with `brew upgrade mediamatch` and remove it with `brew uninstall mediamatch`.

Each Media Match release generates `Formula/mediamatch.rb` from its published archives and `SHA256SUMS`. The release verification workflow installs from this tap and fails if the formula here differs from the one generated for that release. See the [CLI distribution guide](https://github.com/swigerb/MediaMatch/blob/master/docs/distribution/cli.md).
