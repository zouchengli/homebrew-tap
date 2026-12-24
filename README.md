# ZouChengLi Tap

## How do I install these formulae?

`brew info zouchengli/tap/<formula>`

`brew install zouchengli/tap/<formula>`

Or `brew tap zouchengli/tap` and then `brew install <formula>`.

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).

## Hi Voice Tools for macOS

[Hi Voice Tools](https://github.com/zouchengli/hi-voice-tools) is a native audio toolbox for configuring USB recording badges. The Cask installs a universal app for macOS 14+ in Applications and provides the `hi-voice-tools` command. No Swift toolchain is required.

~~~sh
brew install --cask zouchengli/tap/hi-voice-tools
open -a "Hi Voice Tools"
~~~

**Upgrading an installed Cask** — Wait for any device writes to finish and quit the app. The [1.1.0 release](https://github.com/zouchengli/hi-voice-tools/releases/tag/v1.1.0) adds six mic trials, local recording playback and inline network controls.

```sh
brew update
brew upgrade --cask zouchengli/tap/hi-voice-tools
hi-voice-tools --version
```

**Upgrading from the old formula** — If `brew list --formula --versions hi-voice-tools` shows 1.0.0 or 1.0.1, wait for any device writes to finish and quit the app. Run these commands once to move the launcher to the Cask. Local presets and backups are preserved.

~~~sh
brew uninstall --formula hi-voice-tools
brew install --cask zouchengli/tap/hi-voice-tools
~~~

After migration, use `brew upgrade --cask hi-voice-tools` or `brew uninstall --cask hi-voice-tools`. To locate the installed app, run `hi-voice-tools --path`.

The app is ad-hoc signed and has not been notarized by Apple. See the [installation guide](https://github.com/zouchengli/hi-voice-tools#install) or [简体中文说明](https://github.com/zouchengli/hi-voice-tools/blob/main/README.zh-Hans.md) for first-launch details.
