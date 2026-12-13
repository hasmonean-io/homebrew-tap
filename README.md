# stateofmind

A small floating window for macOS that shows what Claude Code is up to: a live visualizer that moves with your sessions, plus how many tokens you've used today and what they would cost at API prices. It wears Windows Media Player-style skins, so you can dress it up however you like.

**[Get stateofmind Premium →](https://stateofmind.hasmonean.io)**: load any Windows Media Player skin and unlock three more visualizations, for a one-time $4.99. The app itself is free.

<p>
  <img src="images/mindintosh-blob.gif" width="400" alt="MindIntosh skin with the Blob visualizer reacting to Claude Code">
</p>
<p>
  <img src="https://public-files.gumroad.com/d5c5tj0kghwj3gz8qw4fckhouurp" width="320" alt="State of Mind skin showing Constellations">
  <img src="https://public-files.gumroad.com/r01e1guzs41smfniq84myeq0q8dr" width="360" alt="Peace Of Mind skin showing Shimmer">
</p>
<p>
  <img src="https://public-files.gumroad.com/pzbgxcblwviuyp1uycp1jht1buyr" width="400" alt="MindIntosh skin showing Tunnel">
  <img src="https://public-files.gumroad.com/jvc0mfe8j8jb62zzz2cdk586tyne" width="400" alt="Mindows 95 skin showing Plane">
</p>
<p>
  <img src="images/9series-constellations.gif" width="346" alt="Windows Media Player 9 Series skin with Constellations">
  <img src="images/headspace-waterfall.gif" width="342" alt="Headspace skin with Waterfall">
</p>

*Bottom row: classic skins loaded with Premium (Windows Media Player 9 Series and Headspace, which are Microsoft's and aren't included).*

Needs macOS 13 or later and [Homebrew](https://brew.sh). Runs on Apple Silicon and Intel.

## Install

With Homebrew:

```sh
brew tap hasmonean-io/tap
brew trust --formula hasmonean-io/tap/stateofmind
brew install stateofmind
stateofmind setup
```

Homebrew 7 and later only install from other people's taps once you trust them, which is what the second line does. On older versions, skip it.

`stateofmind setup` connects it to Claude Code (see below), adds it to Applications so you can open it from Spotlight and Launchpad, and opens it. After that, open it like any other app, or run `stateofmind`.

## Connect it to Claude Code

`stateofmind setup` does this for you. If you skipped it, click **Add to Claude** in the window that opens the first time. Then restart any Claude Code sessions you already have running.

This adds a few entries to `~/.claude/settings.json`: OpenTelemetry settings that point Claude Code at the app, and hooks that tell it when sessions start and end, prompts are sent and tools run. A backup of the file is saved next to it before anything changes. Your Claude Code data stays on your Mac: the app only listens on `127.0.0.1` (port 4318, or the next free one). The only times it goes online are to check GitHub for updates (Homebrew installs) and to check a license key with Gumroad when you enter one.

To undo it, open **Connect › Connect to Claude Code** and click **Disconnect**. Your previous settings are put back.

## Visualizations

Switch with the **Visualizations** menu, ⌘1 to ⌘8, or by right-clicking the visualizer. ⌘0 turns it off.

| | |
|---|---|
| **Ring Scope**, **Line Scope** | A phosphor trace for each working session. Effort adds harmonics, fast mode a shimmer. |
| **Waterfall** | Activity scrolling by as a spectrogram. |
| **Tunnel** | Fly through a tunnel shaped by your sessions. More sessions, faster flight. |
| **Blob** | A sphere that grows spikes for each session and spins with the token flow. |
| **Plane** *(Premium)* | A wireframe landscape: busy spells arrive as mountain ranges. |
| **Constellations** *(Premium)* | Stars drift by and join into constellations as tokens flow. |
| **Shimmer** *(Premium)* | Sweeps of light across a grid. Five busy sessions light up the whole screen. |

## Skins

The **Skins** menu has four built in: State of Mind, Peace Of Mind, MindIntosh and Mindows 95. Each has a usage panel with today's estimated cost, tokens, models and most-used tools: open it with the skin's own button, and close it again when you only want the visualizer.

With Premium you can also load your own Windows Media Player skins (**Skins › Load Skin from .wmz**, ⌘O, or drop a `.wmz` on the window). The app keeps a copy so it stays in the list. None are included: skins you find online belong to their authors.

The **estimated cost** is what your usage would cost at API prices, as reported by Claude Code. On a Pro or Max plan you aren't charged it.

## Premium

Premium unlocks loading your own skins and the Plane, Constellations and Shimmer visualizations. It's a one-time purchase:

1. [Buy it on Gumroad](https://stateofmind.hasmonean.io), or choose **Premium › Buy Premium** in the app. Your license key arrives by email.
2. Choose **Premium › Enter License Key** and paste it.

On a new Mac, enter the same key again.

**Where to find skins.** Plenty of Windows Media Player skins from the 2000s are still online:

- [Windows Media Player Skins Collection](https://archive.org/details/windowsmediaplayerskinscollection) on the Internet Archive: 160+ skins, including most of Microsoft's own.
- [WMP Goodies](https://sites.google.com/view/wmpgoodies/): over 250 skins.

Download a `.wmz` file and load it with **Skins › Load Skin from .wmz**, or drop it on the window. If a skin doesn't work properly, [open an issue](https://github.com/hasmonean-io/homebrew-tap/issues/new) to ask for support.

## Update

stateofmind checks once a day and offers to install updates for you, or choose **stateofmind › Check for Updates**.

## Uninstall

Disconnect it from Claude Code first (see above), then:

```sh
brew uninstall stateofmind
```

The `stateofmind` left in Applications removes itself the next time you open it. Your usage history and loaded skins live in `~/Library/Application Support/stateofmind`.

## Help

Something not working, or an idea? [Open an issue](https://github.com/hasmonean-io/homebrew-tap/issues).

## Credits

Windows Media Player and Windows are trademarks of Microsoft. The 9 Series and Headspace skins pictured are Microsoft's and are shown only to illustrate compatibility. This project isn't affiliated with Microsoft or Anthropic.
