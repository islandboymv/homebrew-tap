# Homebrew tap for Devtop

[Devtop](https://github.com/islandboymv/devtop) is htop for developers, as a native Mac app.

```sh
brew tap islandboymv/tap
brew trust islandboymv/tap        # newer Homebrew asks you to trust third-party taps once
brew install --cask devtop
```

This also links the `devtop` command-line tool. Devtop updates itself, so you don't need `brew upgrade`, though it works too.

The cask is updated automatically when a new Devtop release is published.
