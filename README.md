<h1 align="center">
  <img src="docs/images/icon.png" alt="Tinycast app icon" width="128" height="128"><br>
  Tinycast fork
</h1>

<p align="center">
  An unofficial fork of <a href="https://github.com/abue-ammar/tinycast">Tinycast</a>, the native macOS launcher.
</p>

<p align="center">
  <a href="#install-the-fork"><strong>Install the fork</strong></a> ·
  <a href="#what-the-fork-adds"><strong>What it adds</strong></a> ·
  <a href="#fork-or-upstream"><strong>Fork or upstream?</strong></a>
</p>

<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/MACOS-26%2B.svg?variant=ghost&amp;font=geist-mono&amp;mode=dark&amp;logo=apple" /><img alt="macOS 26 or later" src="https://shieldcn.dev/badge/MACOS-26%2B.svg?variant=ghost&amp;font=geist-mono&amp;mode=light&amp;logo=apple" /></picture>
  <picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/SWIFT-6.svg?variant=ghost&amp;font=geist-mono&amp;mode=dark&amp;logo=swift&amp;valueColor=FB923C" /><img alt="Swift 6" src="https://shieldcn.dev/badge/SWIFT-6.svg?variant=ghost&amp;font=geist-mono&amp;mode=light&amp;logo=swift&amp;valueColor=EA580C" /></picture>
  <a href="LICENSE"><picture><source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/badge/LICENSE-AGPL--3.0.svg?variant=ghost&amp;font=geist-mono&amp;mode=dark&amp;logo=lu:Scale" /><img alt="License: AGPL-3.0" src="https://shieldcn.dev/badge/LICENSE-AGPL--3.0.svg?variant=ghost&amp;font=geist-mono&amp;mode=light&amp;logo=lu:Scale" /></picture></a>
</p>

<p align="center">
  <img src="docs/screenshot.jpg" alt="Tinycast command palette">
</p>

> [!IMPORTANT]
> This is not the official Tinycast, and upstream's maintainers don't support it. Upstream's website,
> docs, Discord, email address and releases are for upstream Tinycast, not for this fork.

Tinycast is built with SwiftUI and AppKit. No dependencies, no Electron, no telemetry. It runs your
Raycast extensions, too. This fork tracks upstream `main` and keeps each addition small, so syncing
stays cheap.

## What the fork adds

- **↑ recalls recently opened entries.** In an empty launcher with the first row selected, press
  ↑ to fill the search with the entry you last opened from the launcher. Press ↑ again for older
  entries and ↓ for newer ones. Press ↓ past the newest entry to clear the search. The history comes
  from the visits that launcher ranking already records, so the fork stores no new data.
- **A snippet keyword can start another one.** With `-ea` and `-eaa`, upstream expands `-ea` as
  soon as you type it, so `-eaa` can never be typed. The fork waits half a second when a keyword
  starts a longer one: type `-eaa` to get the longer snippet, or type `-ea` and pause to get the
  shorter one. Keywords that start no other keyword still expand at once.
- **A narrower launcher.** The palette is 680 points wide instead of 750, so the search bar carries
  less empty space and the clipboard preview stays readable. Interface Size still scales it.

## Why it is a fork

Upstream lists search history as not planned in [What Tinycast Won't Do](docs/not-planned.md) and
suggests a fork to anyone who wants it. That page still says that ↑ won't bring back past searches.
In this fork, it does. The fork also carries fixes that upstream hasn't taken, such as the snippet
keyword change above.

## Install the fork

This fork is source-only and requires macOS 26 or later. It does not publish a Homebrew cask or DMG.

Follow the [fork installation guide](docs/fork.md) to build and install it. If you already use
upstream Tinycast, the guide explains how to switch without losing your data.

## Fork or upstream?

|                 | This fork                                     | Upstream Tinycast                                                                       |
| --------------- | --------------------------------------------- | --------------------------------------------------------------------------------------- |
| Source          | this repository                               | [abue-ammar/tinycast](https://github.com/abue-ammar/tinycast)                           |
| Builds          | none: build it with the [guide](docs/fork.md) | Homebrew cask and DMG, from [Releases](https://github.com/abue-ammar/tinycast/releases) |
| Docs            | this README, for the additions above          | [tinycast.dev/docs](https://tinycast.dev/docs/), for everything else                    |
| Issues and help | no issue tracker                              | upstream's GitHub issues and the channels on [tinycast.dev](https://tinycast.dev)       |

Before you report a problem upstream, check that upstream's own build has it too. Upstream can't help
with the fork's additions.

## License

Tinycast is licensed under the [AGPL-3.0 license](LICENSE), and so is this fork.
