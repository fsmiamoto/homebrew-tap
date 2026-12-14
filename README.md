# Fsmiamoto Tap

## Orbita

On Apple silicon with macOS 15 or later, install the app and open **Orbita** from Spotlight.

```sh
brew trust --cask fsmiamoto/tap/orbita
brew install --cask fsmiamoto/tap/orbita
```

Use `brew upgrade --cask fsmiamoto/tap/orbita` for updates and `orbita --install-browser` for the optional Brave and Chrome extension.

[Switching from the formula or building on Intel](https://github.com/fsmiamoto/orbita/blob/main/docs/guide.md#running-orbita)

## How do I install these formulae?

`brew install fsmiamoto/tap/<formula>`

Or `brew tap fsmiamoto/tap` and then `brew install <formula>`.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "fsmiamoto/tap"
brew "<formula>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
