# Keepers

Issue orders to your AI teammates and jokers. This is a community-maintained
fork of TdlQ's [Keepers](http://pd2mods.z77.fr/keepers.html) for **PAYDAY 2
249** (64-bit, SuperBLT); the original name, options and behaviour are kept.

- **Current release:** `239.3`

## Part of the AI suite

Tested as one stack and meant to run with it. One download for all four:
[**AI Suite**](https://github.com/met94/payday2-ai-suite/releases).

| Mod | Repo | Role |
| --- | --- | --- |
| **LIES** | [met94/Little-Intelligence-Enhancements-x64](https://github.com/met94/Little-Intelligence-Enhancements-x64) | enemy AI |
| **Iter** | [met94/payday2-mod-Iter](https://github.com/met94/payday2-mod-Iter) | navigation and pathing |
| **Keepers** (this mod) | [met94/payday2-mod-Keepers](https://github.com/met94/payday2-mod-Keepers) | bot orders and revives |
| **Monkeepers** | [met94/payday2-mod-Monkeepers](https://github.com/met94/payday2-mod-Monkeepers) | bot bag handling |
| **Useful Bots** 2.6.4 + HopLib 2.1.2 (by Hoppip, not part of this set) | [ModWorkshop #31221](https://modworkshop.net/mod/31221) | bot combat and utility |
| The Fixes (optional) | [ModWorkshop #23732](https://modworkshop.net/mod/23732) | general game fixes |

## Features

- Order modes with icons next to each bot's name: **Stationary**, **Use cover**
  and **Patrol**, plus follow/hold orders for the whole crew.
- Precise positioning: place a mark with GoonMod's Custom Waypoints, shout at a
  bot, and it moves there.
- Stealth: the host can wake a bot with the secondary "Stop AI" control
  (0.5 s hold by default, configurable).
- Bots can be sent to interact with objects and carry bags, at the cost of a
  slower regeneration model.
- Jokers: custom names, health bars, names shared between players, and TeamAI
  movement/suppression settings.
- Shout filtering, so marking cops does not reassign bots by accident.
- Assist revives, stolen-bag retrieval and medic icon colours.

See [MENU_OPTIONS.md](MENU_OPTIONS.md) for every option and mode.

## Requirements

- PAYDAY 2 249, 64-bit.
- [SuperBLT](https://superblt.znix.xyz/).
- [GoonMod's Custom Waypoints](https://pd2mods.z77.fr/goonmodcustomwaypoints.html).
- [No Duplicated Bullets](https://pd2mods.z77.fr/noduplicatedbullets.html).

SuperBLT's dependency manager installs the two dependencies from the
`download_url` entries and prompts for them on first launch. Simple Mod Updater
is optional and only handles version updates.

## Installation

1. Close PAYDAY 2.
2. Remove or rename an older `Keepers` folder in `...\PAYDAY 2\mods\`.
3. Download `Keepers_v239.3.zip` from
   [Releases](https://github.com/met94/payday2-mod-Keepers/releases/latest) and
   extract it so the result is exactly `...\PAYDAY 2\mods\Keepers\mod.txt`.
4. Install GoonMod's Custom Waypoints and No Duplicated Bullets, or accept
   SuperBLT's dependency prompt.
5. Launch the game and open **Mod Options → Keepers**.

If you download the GitHub source ZIP instead, rename the extracted
`payday2-mod-Keepers-master` folder to `Keepers`.

> Do not install two folders with the same `mod.txt` name. SuperBLT treats the
> name as the dependency key and one copy will win unpredictably.

Settings are saved to `...\PAYDAY 2\mods\saves\keepers.txt`.

## Updates

`mod.txt` points SuperBLT's updater at
`releases/latest/download/meta.json` in this repository. Upstream's own update
endpoint is not referenced: it only knows the upstream package and would
overwrite the fork's fixes. Versions are `<upstream revision>.<fork release>`
and tags mirror them (`v239.3`).

## Compatibility

- **Monkeepers** is a separate mod and works alongside Keepers; it requires
  Keepers and uses its order system for bag work.
- **LIES** handles enemy AI. Keepers handles your bots, so the two split the
  work and run fine together.
- **Iter** is optional; Keepers borrows its direct-move helper when it is
  installed.
- **Useful Bots** is compatible and takes over the bot cap and intimidation
  behaviour when installed.
- **The Fixes** is optional; it only patches narrow game bugs.

If something breaks, the game log in `...\PAYDAY 2\mods\logs\` lists the mods
that loaded; attach the latest one to an issue.

Function-level details: [`MAINTAINING.md`](MAINTAINING.md).

## Credits

- Original mod, design and code: **TdlQ**.
- Upstream maintenance r237-r239: **BangL**.
- Translations: chrom[K]a (Russian), NewPJzuza (Thai), LycanCHKN (Italian),
  Arknights (Chinese), Kilowide (Spanish).
- Fork maintenance 239.x: **met94**.

## License

The original Keepers archive (r239) ships no license file, and the original mod
page states none. The fork changes in this repository are released under the
**Unlicense** (public-domain dedication); see [LICENSE](LICENSE).

The original mod name, code, localization files, icons and any retained
original content remain credited to their original authors. No ownership is
claimed over those parts. If you are an original author and want different
terms, open an issue.
