# Homebrew tap for Devtop

[Devtop](https://github.com/islandboymv/devtop) is htop for developers, as a native Mac app.

```sh
brew tap islandboymv/tap
brew trust islandboymv/tap        # newer Homebrew asks you to trust third-party taps once
brew install --cask devtop
```

This also links the `devtop` command-line tool. Devtop updates itself, so you don't need `brew upgrade`, though it works too.

Only want the command-line tool (`devtop who 3000`, `devtop stop 3000`, `devtop free 4000`)?

```sh
brew install islandboymv/tap/devtop-cli
```

The app already includes it, so install one or the other.

The cask and the formula are updated automatically when a new Devtop release is published.
