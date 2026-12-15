# michalito/homebrew-tap

Homebrew tap for [llmer](#llmer) and [Queue Focus](#queue-focus).

## llmer

llmer is a macOS menu bar app that shows
how much usage is left on your Claude and Codex subscriptions. Requires macOS 26 or later.

```sh
brew install --cask michalito/tap/llmer   # app in /Applications, `llmer` on the PATH
brew upgrade --cask llmer                 # update
brew uninstall --cask llmer               # remove (add --zap to delete its data too)
```

The releases on this repository hold the built app and command line tool. The source is not public.
A running app relaunches itself into the new version after `brew upgrade`.

### Installing llmer by hand

Download `llmer-<version>.zip` from the [releases page](https://github.com/michalito/homebrew-tap/releases),
unzip it, and move `llmer.app` to your Applications folder. The app is signed with a self-signed
certificate rather than notarised by Apple, so the first time you open it macOS will refuse; go to
System Settings > Privacy & Security and choose "Open Anyway", then open it again. The `llmer`
command is inside the bundle, at `llmer.app/Contents/MacOS/llmer-cli`; link it somewhere on your
PATH if you want it. Homebrew does all of this for you and also handles updates.

## Queue Focus

[Queue Focus](https://github.com/michalito/queue-focus) is a task queue that keeps one task in view in
the menu bar. Requires macOS 14 or later.

```sh
brew install --cask michalito/tap/queue-focus   # app in /Applications, `qf-sync` on the PATH
brew upgrade --cask queue-focus                 # update; open it again if Homebrew does not
brew uninstall --cask queue-focus               # remove (add --zap to delete your tasks and settings too)
```

The app comes from the [Queue Focus releases](https://github.com/michalito/queue-focus/releases). It has
an ad hoc signature rather than a Developer ID and is not notarised by Apple, so the cask checks the
download against its checksum and clears the quarantine flag, and macOS opens it without asking.
The checksum shows the file is the one published, not who published it. If Queue Focus is already in
Applications, installed by hand, quit it and add `--force` to the install to replace it; your tasks and
settings are kept apart from the app and stay. Upgrading and uninstalling quit the app first. Turn off
Launch at Login before uninstalling.
