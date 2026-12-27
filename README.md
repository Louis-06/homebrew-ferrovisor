# Homebrew tap for Ferrovisor

[Ferrovisor](https://github.com/Louis-06/ferrovisor) runs Windows 11 ARM and Linux virtual machines on Apple Silicon Macs.
You need macOS 15 or later.

## Install

```sh
brew install --cask louis-06/ferrovisor/ferrovisor
```

This installs the app and the `fvctl` command.

The app is **not notarized by Apple**, so macOS blocks the first launch. If you trust the copy you have, go to
System Settings > Privacy & Security and click **Open Anyway**.

If you already installed Ferrovisor from the disk image, quit it and add `--force` to replace that copy. Your virtual
machines are stored elsewhere and are not touched.

## Upgrade

Shut down your virtual machines and quit Ferrovisor first.

```sh
brew update
brew upgrade --cask ferrovisor
```

If you use bridged or host-only networks, reinstall the network helper from the **Networks** window afterwards.

## Uninstall

If you installed the network helper, remove it from the **Networks** window first.

```sh
brew uninstall --cask ferrovisor
```

Your virtual machines stay in `~/Library/Application Support/Ferrovisor`.

## Problems

Please report them in the [main repository](https://github.com/Louis-06/ferrovisor/issues).
