# Homebrew tap

My apps for [Homebrew](https://brew.sh), for Macs with Apple silicon.

| | | |
|---|---|---|
| [Yonder](https://github.com/Shrishesha4/yonder) | a file explorer for this computer and your servers | `brew install --cask shrishesha4/tap/yonder` |
| [Snip](https://github.com/Shrishesha4/snip) | screenshots and screen recordings from the menu bar | `brew install --cask shrishesha4/tap/snip` |
| [Brain](https://github.com/Shrishesha4/brain) | shared memory for all your coding agents | `brew install shrishesha4/tap/brain shrishesha4/tap/brain-app` |

Brain also has a service that keeps its index up to date. Start it once, and it starts at every login:

    brew services start shrishesha4/tap/brain

These apps aren't notarized by Apple, so macOS stops them the first time. Allow them in System Settings → Privacy & Security →
Open Anyway.

## Update and remove

    brew upgrade
    brew uninstall --cask yonder snip brain-app
    brew services stop shrishesha4/tap/brain && brew uninstall brain

Uninstalling with `--zap` also puts an app's settings and caches in the trash. For Brain that includes the search index, but never
your notes.
