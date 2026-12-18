# homebrew-tap

Homebrew tap of matthxie.

## Switchboard City

```sh
brew install --cask matthxie/tap/switchboard-city
```

The app is ad-hoc signed, not notarized. The cask clears the quarantine flag after install.
`apps/macos/release.sh --publish` in matthxie/switchboard-city rewrites `version` and `sha256` in
`Casks/switchboard-city.rb`. The sha256 in the template is a placeholder until the first publish.
