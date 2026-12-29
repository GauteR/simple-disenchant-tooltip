# Simple Disenchant Tooltip

Adds disenchanting info to item tooltips in **World of Warcraft: Forever**. Hover a piece of gear to see what it will likely break into. Hover an enchanting material to see which gear drops it.

## What it does

- **Enchanting materials** (Strange Dust up to Nexus Crystal): you see the two best kinds of gear to disenchant for that material, with their item-level range.
- **Gear**: you see every material the item can give, sorted from most to least likely.
- **Colours show the odds**: green is likely, yellow is possible, grey is rare. The tooltip shows no percentages.
- **Disenchant value**: if you run TradeSkillMaster or Auctionator, a **Disenchant** line shows the expected auction value of the most likely result. TSM is asked first, then Auctionator. The other result lines are not priced.
- **Forever data**: items people have actually disenchanted in Forever are used first. Other items fall back to the classic item-level tables. Gear outside those tables uses the nearest level band.
- **Wands made by Enchanters** show "Cannot be disenchanted".

## Install

1. Copy the `simple-disenchant-tooltip` folder into your Forever AddOns folder, for example `World of Warcraft\_forever_\Interface\AddOns\simple-disenchant-tooltip`.
2. Restart the game, or log out and back in. After later updates, `/reload` is enough.
3. Enable **Simple Disenchant Tooltip** in the character addon list if it is off.

Optional: **TradeSkillMaster** or **Auctionator** for the Disenchant value. Without them you still get all the other lines.

Optional: **Blazon** (0.5.0 or newer) supplies the tooltip colours. Without it the addon uses its built-in colours.

## Using it

Just hover items. There is nothing to open.

| Command | What it does |
| --- | --- |
| `/sdt` | Prints whether the tooltips are on. |

There is no Options panel; it was removed in 1.3.0. Settings live in `Config.lua` (below).

## Settings

Edit `simple-disenchant-tooltip/Config.lua`, then `/reload`. The addon saves nothing between sessions.

| Setting | Default | What it does |
| --- | --- | --- |
| `ENABLED` | `true` | Master switch. `false` turns off the tooltips and `/sdt`. |
| `MATERIAL_SOURCES` | `true` | Show the two best gear sources when you hover a material. |
| `ITEM_OUTCOMES` | `true` | Show the expected materials when you hover gear. |
| `OUTCOME_LEVEL_FALLBACK` | `true` | Use the nearest level band for gear outside the classic tables. |
| `OBSERVED_ITEMS` | `true` | Use in-game Forever observations for known items before the level bands. |
| `OBSERVED_LEVELS` | `true` | Use Forever item-level ranges on material tooltips. |
| `OBSERVED_CHANCES` | `{ 75, 35, 10 }` | Chances given to the first, second and third result of an observed item. |
| `OUTCOME_PRICES` | `true` | Show the Disenchant value line when a price is known. |
| `TSM_PRICE_SOURCE` | `"DBMarket"` | TSM price source used for material prices. |
| `CHANCE_GREEN` | `75` | Chance (%) at or above which a line is green. |
| `CHANCE_YELLOW` | `35` | Chance (%) at or above which a line is yellow. |
| `USE_BLAZON_COLORS` | `true` | Take tooltip and chat colours from Blazon when it is installed. |
| `ADDON_NAME` | `"Simple Disenchant Tooltip"` | Name the addon gives Auctionator when it asks for prices. |
| `SLASH_COMMAND` | `"/sdt"` | The slash command to register. |

`VERSION` is used by the release and publish scripts, not by the game. The packaged TOC gets its version from `@project-version@`.

## Development

### Tests

You need `lua` on your PATH. From the repo root:

```bash
for f in tests/test_*.lua; do lua "$f"; done
```

There are eight test files: `test_materials`, `test_observed`, `test_observed_levels`, `test_observed_levels_update`, `test_pricing`, `test_tooltip`, `test_release_meta` and `test_changelog_meta`.

### Install locally

```bash
./scripts/publish-local.sh
```

```powershell
.\scripts\publish-local.ps1
```

This copies the addon into your Forever AddOns folder. Override the target with `--destination` / `-Destination`, the `SIMPLE_DISENCHANT_TOOLTIP_FOREVER_ADDONS` environment variable, or `scripts/forever-addons.path`. Then `/reload` in game.

### Updating the Forever data

The observed level ranges come from BootyBayBroker and are refreshed with `scripts/update-observed-levels.sh` / `.ps1`. See [`docs/DISENCHANT.md`](docs/DISENCHANT.md) for the steps.

### Release

```bash
./scripts/release.sh --dry-run
```

```powershell
.\scripts\release.ps1 -DryRun
```

See [`docs/RELEASE.md`](docs/RELEASE.md).

### Docs

| Doc | Contents |
| --- | --- |
| [`docs/DISENCHANT.md`](docs/DISENCHANT.md) | Data sources, tooltip behaviour, observed-data updater |
| [`docs/GLOSSARY.md`](docs/GLOSSARY.md) | Addon-specific terms |
| [`docs/RELEASE.md`](docs/RELEASE.md) | Packaging and release to CurseForge / GitHub |
| [`docs/CURSEFORGE.md`](docs/CURSEFORGE.md) | Store description for CurseForge / Wago |
| [`CHANGELOG.md`](CHANGELOG.md) | Release history |

## License

[MIT](LICENSE) © 2026 GauteR
