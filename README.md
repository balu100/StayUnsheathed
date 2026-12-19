# StayUnsheathed

**Keep your weapon drawn in World of Warcraft Retail whenever the game state allows it.** A standalone continuation of the original addon, with no Ace3 or other required libraries.

[Install from CurseForge](https://www.curseforge.com/wow/addons/stayunsheathedstandalone) · [Download a release](https://github.com/balu100/StayUnsheathed/releases/latest) · [Changelog](CHANGELOG.md)

## Quick start

1. Install through CurseForge, or extract the release ZIP into `World of Warcraft/_retail_/Interface/AddOns/`. The result should be `AddOns/StayUnsheathed/StayUnsheathed.toc`.
2. Log in and run `/su status` to see your settings. Use `/su enable` if needed.

**Compatibility:** Maintainer-tested on Retail 12.0.0–12.2.0, including the 12.2.0 PTR. Later patches are not verified.

## When it acts

- Draws a sheathed weapon without toggling an already drawn weapon.
- Does not act in combat, while mounted, in vehicles or known vehicle-like states, or while swimming and moving.
- Can be enabled or disabled for the current specialization and configured separately for resting areas.
- Skips unsafe or unreadable aura states rather than guessing. The list of vehicle-like effects is not exhaustive.

## Commands

| Command | What it does |
| --- | --- |
| `/su help` · `/su status` | Show help or the current settings |
| `/su enable` · `/su disable` · `/su toggle` | Turn the addon on or off |
| `/su togglespec` | Toggle behavior for the current specialization |
| `/su togglecity` | Toggle behavior in resting areas |
| `/su setchecktimer 1` | Set the periodic check interval in seconds (minimum 1) |
| `/su togglemute` | Opt into muting four client-wide sheath sound files |

If weapons stay sheathed, check `/su status`, then try again outside combat and other restricted states. Sound muting is off by default. It affects those files across the client while active; restoring them can also affect another addon that muted the same files.

## Source and upgrades

[`StayUnsheathed.lua`](StayUnsheathed.lua) contains the addon logic. Player aura changes trigger a check, with a timer as a fallback. The addon calls `ToggleSheath()` only after confirming the player is sheathed and the other checks pass. This is not a guarantee of how every future Retail patch will handle a game state.

Settings are per character. On upgrade, the addon reads the current character's legacy AceDB entry when available. Settings previously saved by a standalone build take priority; already overwritten preferences cannot be restored automatically. Version 3.1.2 also preserves specialization preferences if Retail temporarily reports incomplete or duplicate IDs.

Original addon by **Zordiak (david2278, Darkspear-US)**, [Stay Sheathed on CurseForge](https://www.curseforge.com/wow/addons/stay-sheathed). This continuation retains the [GPL-3.0 license](LICENSE).
