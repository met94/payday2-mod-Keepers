# Keepers

Issue orders to your AI teammates and jokers - a community-maintained fork of
TdlQ's [Keepers](http://pd2mods.z77.fr/keepers.html), updated for
**PAYDAY 2 248.2** (64-bit, SuperBLT).

The mod keeps the original name, options, localization and player-facing
behaviour. Version **239.3** is the current fork release; **239.1** was the
first one, merging upstream revisions r237-r239 (code maintenance by BangL) and
adding three fixes that upstream r239 does not carry. 239.2 changed composition
with other AI mods, keeps Keepers' own `kpr_done` path in
`CopLogicIdle.clbk_action_timeout`, and turns the declared dependencies into
real ones. 239.3 is documentation only.

## Part of the AI suite

This mod is tested as one stack with the rest of our 248.2 AI suite, and is
intended to be run together with it:

| Mod | Repo | Role |
| --- | --- | --- |
| **LIES** | [met94/Little-Intelligence-Enhancements-x64](https://github.com/met94/Little-Intelligence-Enhancements-x64) | enemy AI: detection, aim, cover, travel |
| **Iter** | [met94/payday2-mod-Iter](https://github.com/met94/payday2-mod-Iter) | navigation, coarse search, nav-link queue, level nav fixes |
| **Keepers** (this mod) | [met94/payday2-mod-Keepers](https://github.com/met94/payday2-mod-Keepers) | bot orders, revives, jokers |
| **Monkeepers** | [met94/payday2-mod-Monkeepers](https://github.com/met94/payday2-mod-Monkeepers) | bot bag logistics |
| **Useful Bots** 2.6.3 (by Hoppip, not part of this set) | [ModWorkshop #31221](https://modworkshop.net/mod/31221) | bot combat and utility; requires HopLib |
| The Fixes (optional) | - | general game fixes |

## Status

- Upstream: TdlQ (original author), BangL (r237-r239 maintenance).
- This repository: fork maintenance by met94.
- Base: upstream r239; first fork release 239.1.
- Verification: static compatibility checks against the 248.2 game Lua; an
  in-game smoke test is still pending.
- Auto-updates come from this repository's GitHub releases, not from
  `pd2mods.z77.fr`. The upstream feed serves the unpatched r239 package and
  would overwrite the fork's fixes.

## Main features

From the original mod page:

> This mod lets you issue various types of order to your NPC teammates,
> including jokers.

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

- PAYDAY 2 248.2, 64-bit.
- [SuperBLT](https://superblt.znix.xyz/).
- GoonMod's Custom Waypoints.
- No Duplicated Bullets.

Simple Mod Updater is optional. SuperBLT's own dependency manager installs
GoonMod's Custom Waypoints and No Duplicated Bullets from the `download_url`
entries and prompts for them on first launch; the updater is only needed for
version updates.

## Installation

1. Close PAYDAY 2.
2. Remove or rename an older `Keepers` folder in `...\PAYDAY 2\mods\`.
3. Download `Keepers_v239.3.zip` from
   [Releases](https://github.com/met94/payday2-mod-Keepers/releases/latest)
   and extract it so the result is exactly:
   `...\PAYDAY 2\mods\Keepers\mod.txt`
4. Install GoonMod's Custom Waypoints and No Duplicated Bullets, or accept
   SuperBLT's dependency prompt for them.
5. Launch the game and open **Mod Options -> Keepers**.

If you download the GitHub source ZIP instead, rename the extracted
`payday2-mod-Keepers-master` folder to `Keepers`.

> Do not install two folders with the same `mod.txt` name. SuperBLT treats the
> name as the dependency key and one copy will win unpredictably.

## Auto-updates and versioning

`mod.txt` points SuperBLT's updater at
`releases/latest/download/meta.json` in this repository.

Versions use `<upstream revision>.<fork release>`:

- `239.1` is the first fork release on top of upstream r239;
- `239.2`, `239.3`, ... are later fork releases on the same upstream base;
- after merging a new upstream revision the base changes (`240.1`).

Upstream integer revisions are never reused, so a future TdlQ/BangL release
cannot collide with a fork build. Release tags mirror the version (`v239.3`).

Upstream's own update endpoint is deliberately not referenced: it only knows
about upstream packages.

## Changes in 239.3

Documentation only. `README.md` now states the AI suite this fork is tested
with - LIES, Iter, Keepers, Monkeepers and Useful Bots 2.6.3 (Hoppip,
ModWorkshop #31221, requires HopLib), with The Fixes optional - and links each
maintained repository. The shipped docs no longer publish load order or priority
numbers. No option, localization, Lua or composition change.

## Changes in 239.2

AI-suite load order and composition:

- `mod.txt` now declares `priority` 10 and modern `dependencies`
  (`GoonMod's Custom Waypoints`, `No Duplicated Bullets`, with HTTPS
  `download_url`), replacing the legacy `simple_dependencies` object that
  SuperBLT no longer reads. SuperBLT's dependency manager now enforces them, so
  they are a **new hard requirement**; 239.1 silently started without them.
- A `core/lib/utils/corecode` pre-hook defines the `Keepers` global before any
  other mod's load-time guard reads it. The stub is marked `Keepers._stub =
  true` and carries no methods: only load-time truthiness checks (Useful Bots'
  `if Keepers then return end`, Monkeepers' `if not Keepers then return end`)
  see it. `menumanager.lua` later populates that same `Keepers` table and clears
  `_stub`; it does not replace the table. Runtime consumers such as Monkeepers'
  `Keepers:` calls therefore run against the real table.
- `CopLogicIdle.queued_update` is a wrapper around the function that is current
  at load time: the keeper order block (stationary stand, patrol distance exit,
  cover relocation) is unchanged, and the rest of the idle logic - detection,
  old-action handling, jobless checks, pathing - is whatever the game or LIES
  installed there. The keeper block runs before that function's detection
  update; 239.1 ran detection first, so detection side effects land one tick
  later, and on the use cover and patrol relocation paths - where the wrapper
  returns before delegating - that tick's detection update is skipped rather
  than delayed. Keeper decisions are unchanged.
- `CopLogicIdle.clbk_action_timeout` keeps a narrow `kpr_done` path. For
  Keepers' special objectives it repeats the pre-239.2 cleanup
  (`on_delayed_clbk`, `action_timeout_clbk_id = nil`, `action_expired = true`,
  idle action restart) and skips `objective_complete_clbk`; every other
  objective delegates to the function current at load time, which for the
  tested suite is LIES' normal completion path. Keepers supplies this guard
  itself, so there is no LIES version requirement.
- `TeamAIMovement.chk_action_forbidden` chains the function captured at load
  time instead of `TeamAIMovement.super`, so LIES' hold guard still runs under
  Keepers' reload/stand rule.

No keeper behaviour changes; see "Compatibility" for the resulting load order.

## Changes in 239.1

Merged from upstream r237-r239 (code maintenance by BangL):

- Iter and its pathing hooks are no longer required; optional Iter r203 direct
  paths still work.
- Own coarse path distance to interaction positions; each search gets its own
  search data.
- Idle animation no longer restarts while it is already returning to idle.
- `hostage_trade` forwards additional parameters.

Fork-only fixes:

- `PlayerStandard._get_interaction_target` forwards the `secondary` parameter
  (introduced in U240.3), so inspire/long-distance revive targeting no longer
  leaks into team-AI shout filtering.
- Bot bag pickups use `sync_carry_interacted` (introduced in U241), fixing
  multiplayer bag and UI sync.
- Removed a redundant `_debug` toggle in the cover-registration wrapper.

## Compatibility

Keepers hooks 43 game files, mostly AI managers and cop logic. It composes with
mods that wrap different functions, but an AI overhaul that overrides the same
functions can conflict. After installing, check `...\PAYDAY 2\mods\logs\`; the
expected line is `Setting up mod 'Keepers'` and there should be no
`FATAL ERROR`.

Keepers and Monkeepers are separate mods and can be used together.

Concretely:

- **LIES** owns the normal `CopLogicIdle` body. Keepers contributes the keeper
  order block (stationary stand, patrol distance exit, cover relocation) and the
  narrow `kpr_done` path in `CopLogicIdle.clbk_action_timeout`, then delegates
  everything else to the function it captured. That includes normal completion
  handling, which is LIES'. Keepers supplies the `kpr_done` guard itself, so
  there is no LIES version requirement: the guard does not depend on LIES
  carrying it.
- **Iter** keeps its path extensions; Keepers no longer requires them (r239) and
  only reuses `itr_direct_to_pos` when Iter is present.
- **Monkeepers** (87.3) keeps its hard dependency on Keepers and does not touch
  `CopLogicIdle.queued_update`. It no longer overrides
  `TeamAILogicIdle.action_complete_clbk` - that wrapper was retired because
  LIES 8.57.2+ carries the `action_expired` guard and keeps the `shoot`/`walk`
  branches - so its only remaining override is `InteractionExt.set_active`, the
  shelf-carry fix. It runs before Keepers, so Keepers' idle-order wrapper sits
  over LIES' `CopLogicIdle.queued_update`.
- **Useful Bots** post-hooks `CopBrain.on_intimidated` after Keepers has
  installed its conversion wrapper.
- **The Fixes** only patches narrow game bugs and is optional.

Dependencies are declared through the modern `dependencies` table, which
SuperBLT reads in `BLTMod.lua`; each entry carries a `download_url` so
SuperBLT's dependency manager can fetch it. Install the dependencies manually or
accept its prompt. Simple Mod Updater is not involved in that step - it only
handles mod version updates.

No player-facing keeper behaviour change is expected from this order: converted
jokers keep the same orders (stationary, use cover, patrol, follow, hold) and
the same revive and interaction behaviour as in 239.1. The only observable
difference is the detection ordering described under "Changes in 239.2":
detection side effects may land one tick later, and on the use cover and patrol
relocation paths that tick's detection update is skipped instead of delayed.
Keeper decisions do not change.

## Development

Repository layout:

```text
lua/            hooks into game AI, network, HUD and menu code
menu/options.txt  SuperBLT options menu definition
loc/            translations
changelog.txt   release notes / player notes
README.md       this file
MENU_OPTIONS.md player-facing option guide
```

Lua syntax gate (LuaJIT is not shipped in this repository):

```powershell
luajit -bl lua\*.lua
```

When changing code that mirrors a game function body, also check free variables
against the matching 248.2 game file.

Release checklist: bump `version` in `mod.txt`, prepend a `Revision N:` block to
`changelog.txt` (newest first, ending with `Player notes:`), build a zip whose
single root folder is `Keepers`, and publish it with a `meta.json` asset from a
release tagged `v<version>`. The asset is an array containing `ident`
(`Keepers`), `version` (must equal `mod.txt`), `download_url` and optionally
`patchnotes_url`.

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
