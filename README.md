# Homebrew tap

Homebrew casks and formulae for padmk's tools.

## Headroom

Headroom is a menu bar app for Apple silicon Macs running macOS 26 or later. When memory runs short, it stops a large command-line job to keep the Mac responsive. A stopped job can lose unsaved work. By default, size alone never triggers a stop.

```sh
brew install --cask padmk/tap/headroom
```

Open **Headroom** from Applications and choose **Start guard**. The app can show notifications. The guard runs at login and keeps working after you quit the menu bar app. To start it from Terminal and check that it is running, use these commands.

```sh
memory-guard service install
memory-guard status
```

**Before installing**, check that you trust this tap. The app has an ad hoc signature and no Apple notarization. Homebrew checks the ZIP against the SHA-256 in the cask. The cask then removes the quarantine attribute from this app. Gatekeeper may block a direct download.

**Privacy and controls**

The guard reads process metadata locally. Status and history can include command arguments, file paths and agent session IDs. Keep secrets out of command arguments and check logs before sharing them. Settings live in `~/.config/memory-guard` and local history in `~/.local/state/memory-guard`.

Use `memory-guard service uninstall` to stop the guard and remove its login service. Pausing optional limits leaves emergency memory protection on. To remove an optional command hook you installed, run `memory-guard hook uninstall` before removing the app.

**Updates and removal**

- Update with `brew upgrade --cask padmk/tap/headroom`. Upgrading or reinstalling removes the bundled login service. Choose **Start guard** again or run `memory-guard service install` and check `memory-guard status`.
- Remove the app and its login service with `brew uninstall --cask padmk/tap/headroom`. Settings and history stay on disk. Add `--zap` to remove them too. They are shared with other installations of the CLI.

[Release notes and checksums](https://github.com/padmk/homebrew-tap/releases/tag/headroom-v1.1.0) · [Report an issue](https://github.com/padmk/homebrew-tap/issues)

## Portside

```sh
brew install --cask padmk/tap/portside
```

[Portside](https://github.com/padmk/portside) keeps your local dev servers running, in one place: a menu bar app, a dashboard, a CLI and an MCP server for coding agents. The cask needs macOS 26 or later on Apple Silicon. Report problems in the [Portside repository](https://github.com/padmk/portside/issues).

To build the command-line tool and dashboard from source instead, without the menu bar app, use `brew install --formula padmk/tap/portside`, on macOS or Linux. Install either the cask or the formula, not both.

## Backstage

```sh
brew install padmk/tap/backstage
backstage setup
```

[Backstage](https://github.com/padmk/backstage) lets AI agents use your Mac's apps in the background, while you keep working: an MCP server and a signed helper app, with a list of the apps agents may use. The formula builds the app from source and needs macOS 26 or later on Apple Silicon and the Xcode command line tools; `backstage setup` installs it into Applications and asks for Accessibility. Run `backstage setup` again after `brew upgrade backstage`, and `backstage uninstall` before `brew uninstall backstage`. Report problems in the [Backstage repository](https://github.com/padmk/backstage/issues).

## Bruse

```sh
brew install padmk/tap/bruse
bruse setup
```

[Bruse](https://github.com/padmk/bruse) gives local AI agents background control of your real browser, without taking focus or moving the cursor: an MCP server and a browser extension for Brave or Chrome. The formula works on macOS and Linux (Linux is tested less) and needs Node.js 26 or later; `bruse setup` installs the extension and registers the MCP server with your agent clients. Run `bruse setup` again after `brew upgrade bruse`, and `bruse uninstall` before `brew uninstall bruse`. Report problems in the [Bruse repository](https://github.com/padmk/bruse/issues).

Each project's release workflow updates its own files here (`Casks/portside.rb` and `Formula/portside.rb` for Portside, `Formula/backstage.rb` for Backstage, `Formula/bruse.rb` for Bruse); do not edit them by hand.
