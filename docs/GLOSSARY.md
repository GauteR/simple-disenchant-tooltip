# Glossary — Simple Disenchant Tooltip

Terms specific to this addon (`simple-disenchant-tooltip/`). Scope: **World of Warcraft: Forever** (`Interface: 16001`). Generic WoW/Forever and packaging terms: see the parent collection glossary (`docs/GLOSSARY.md` in the `wow-addons` root).

---

## Disenchant model

| Term | Meaning |
| --- | --- |
| **DE** | Short for disenchant. Used in config comments, locale strings and docs. |
| **Source** | A band (quality + type + item-level range) in which a material drops. Material tooltips list sources. Built by `Tables:BuildMaterialSources()`. |
| **Outcome** | One expected result of disenchanting an item: `{ id, chance, min, max }` (material item id, chance in percent, quantity range). Gear tooltips list outcomes. |
| **Band** | A row in a forward table: `minLevel`, `maxLevel` and its `outcomes`. Defined in `Data/Tables.lua`. |
| **Forward table** | `Tables.FORWARD[quality][type]` — item-level band to outcomes. Based on Vanilla Classic 1.12 data. |
| **Material (reagent)** | An Enchanting reagent that disenchanting yields (dusts, essences, shards, Nexus Crystal). Names in `Tables.MATERIAL_NAMES`. Only Vanilla reagents are covered. |
| **Material source (reverse index)** | Map material id to its list of sources, built from `Tables.FORWARD` and cached as `Materials.BY_ID`. |
| **Merged source group** | Sources of one material grouped by quality + type; level range is the union, chance is the maximum. `Materials:GetTopSources()` returns the top N (default 2). |
| **Quality key** | Internal string `UNCOMMON`, `RARE` or `EPIC`. `Materials:QualityKey()` maps API quality 2/3/4 to it. |
| **Type key** | `ARMOR`, `WEAPON` or `ANY`. `ANY` is used for Rare and Epic tables, which do not split by type. |
| **Colour role** | Semantic name (`HIGH`, `MEDIUM`, `LOW`, `MUTED`, `TOTAL_LABEL`, ...) in `Colors.lua`. Resolves from a Blazon colour token when Blazon is installed, else a literal RGB fallback. |
| **WEAPON classification** | `Materials:ClassifyItemType()` treats equip locations in `WEAPON_EQUIP` as `WEAPON`, including shields, off-hands, held-in-off-hand, ranged and thrown. |
| **Rank** | Position of an outcome in its band (1 primary, 2 secondary, 3 shard). Used for observed chances. |
| **Primary / secondary / shard** | The three outcome roles in uncommon bands. Armor is dust-primary, weapons are essence-primary. |
| **RARE_ANY / EPIC_ANY** | Rare band table (guaranteed shard by item level) and Epic band table (Nexus Crystal band). |
| **Not disenchantable** | Gear that matches quality/type but cannot be disenchanted (the four Enchanting wands, item ids 11287-11290). `Materials:IsNotDisenchantable()`; the tooltip shows a grey "Cannot be disenchanted" line. |
| **Tracked material** | An item id that exists in the reverse index. Tracked items get source lines, never outcome lines. `Materials:IsTracked()`. |
| **Level fallback (clamp)** | With `OUTCOME_LEVEL_FALLBACK`, an item level outside all bands (or in a gap) uses the nearest band (`FindNearestRange`; ties prefer the lower band). |

---

## Observed data pipeline

| Term | Meaning |
| --- | --- |
| **Observed items** | `Data/ObservedItems.lua`: item name to the material ids it was seen to disenchant into. Maintained by hand, names added alphabetically. Flag: `OBSERVED_ITEMS`. |
| **Observed outcomes** | Outcomes from `Tables:GetObservedOutcomes()`. Picks the uncommon band containing every observed material (closest to the item level when several match) and replaces chances by rank. Returns `nil` for non-Uncommon quality or when no band fits, so the item-level lookup is used. |
| **Observed chances** | `OBSERVED_CHANCES = { 75, 35, 10 }`: chance for primary, secondary and shard rank. |
| **Observed levels** | `Data/ObservedLevels.lua`: material to quality to type to `{ minLevel, maxLevel }`, the union of item-level bands where the material drops. Generated, never edited by hand. Flag: `OBSERVED_LEVELS`. |
| **ApplyObservedLevels** | `Materials:ApplyObservedLevels()` replaces a merged group's Vanilla level range with the observed range. For Uncommon groups with a rank it also sets the rank chance. No-op when disabled or nothing observed. |
| **BootyBayBroker (BBB)** | Source site for observed Forever DE odds (`bootybaybroker.com/forever/crafting/disenchant`). Returns 403 to scripts, so the page must be saved from a browser. |
| **Saved page** | HTML saved from BBB and passed to the updater. Saved pages under `scripts/.cache/` are gitignored. |
| **update-observed-levels** | `scripts/update-observed-levels.sh` / `.ps1` wrappers around `scripts/update_observed_levels.lua`. Regenerates `Data/ObservedLevels.lua` from a saved page. |
| **observed_levels.lua (script helper)** | `scripts/observed_levels.lua`: pure helpers that parse the saved page and build the data file; no I/O. Holds `SOURCE_URL`. |
| **--dry-run / -DryRun** | Preview band changes without writing. |
| **--no-bump / -NoBump** | Skip the automatic patch bump of `Config.VERSION` after a changed data file. |
| **Data-only release** | A release where only generated data changed; the updater bumps `Config.VERSION` by a patch (`release_meta.bump_patch`). The updater does not commit or tag; `release.sh` does. |

---

## Pricing

| Term | Meaning |
| --- | --- |
| **Pricing** | `Pricing.lua`: soft-dependency price lookups, expected-value math and money formatting. |
| **Soft dependency** | TSM and Auctionator are listed in TOC `OptionalDeps`; the addon works without them and returns `nil` prices when absent. |
| **TSM** | TradeSkillMaster. Queried through global `TSM_API.GetCustomPriceValue`. Preferred price source. In-game behaviour on Forever is Unverified (per `docs/DISENCHANT.md`). |
| **TSM_PRICE_SOURCE** | TSM custom price key, default `"DBMarket"`. |
| **DBMarket** | Default TSM price source used for unit prices. |
| **TSM item string** | `i:<id>`, or the result of `TSM_API.ToItemString("item:<id>")` when available. |
| **Auctionator price** | Last scanned AH price via `Auctionator.API.v1.GetAuctionPriceByItemID`, using `Config.ADDON_NAME` as caller id. |
| **Unit price** | `Pricing:GetUnitPrice()`: TSM first, then Auctionator. Copper, or `nil`. |
| **Expected copper (EV)** | `(chance / 100) x average quantity x unit price`, where average quantity is `(min + max) / 2`. `Pricing:ExpectedCopper()`. |
| **Most likely outcome** | Highest-chance outcome; ties keep the first. `Pricing:MostLikelyOutcome()`. |
| **Disenchant value line** | Double line labelled "Disenchant" (yellow) with the white money string, showing the EV of the most likely outcome only, not the sum of all outcomes. Omitted when that outcome has no price. |
| **FormatMoney** | Formats copper as gold/silver/copper with 12x12 coin icons. Zero denominations are hidden; leading zero only on denominations below the highest shown (`1c`, `1s 01c`, `1g 01s 01c`). |

---

## Config feature flags

| Term | Meaning |
| --- | --- |
| **Config** | `simple-disenchant-tooltip/Config.lua`: constants edited in Lua (no SavedVariables). Reload with `/reload` after changes. |
| **ENABLED** | Master flag. `false` disables slash command, tooltips and Options, and prints a chat notice at login. |
| **MATERIAL_SOURCES** | Material hover shows the top two sources. |
| **ITEM_OUTCOMES** | Gear hover shows all expected outcomes (also gates the "Cannot be disenchanted" notice). |
| **OUTCOME_LEVEL_FALLBACK** | Clamp out-of-range item levels to the nearest band. |
| **OBSERVED_ITEMS** | Prefer observed outcomes for known item names. |
| **OBSERVED_LEVELS** | Use observed item-level ranges on material source lines. |
| **OBSERVED_CHANCES** | Rank chances for observed items (`{ 75, 35, 10 }`). |
| **OUTCOME_PRICES** | Append the Disenchant value line when a price exists. |
| **CHANCE_GREEN / CHANCE_YELLOW** | Colour thresholds (defaults 75 and 35). |
| **VERSION** | Display version in Options while TOC `## Version:` is still `@project-version@`; bumped by the data updater. |
| **ADDON_NAME** | Display name; also the caller id passed to Auctionator. |
| **SLASH_COMMAND** | Slash command string, default `/sdt`. |

---

## Tooltip display

| Term | Meaning |
| --- | --- |
| **Chance colour** | `Materials:ChanceColor()`: green for chance >= `CHANCE_GREEN`, yellow for >= `CHANCE_YELLOW`, grey otherwise (grey also for non-numeric). No percentages are printed. |
| **Source line** | Format `"<Quality> <Type>, item level <min>-<max>"` (`SOURCE_LINE_FMT`). |
| **Outcome line** | Format `"<Material> <qty>"` (`OUTCOME_LINE_FMT`); quantity is a single number or `min-max`. Sorted by chance descending, then material id. |
| **AppendForItem** | Entry point per tooltip and item id. Order: skip if disabled or already appended; non-disenchantable notice; material sources; otherwise gear outcomes. |
| **AppendSources / AppendOutcomes** | Material-hover and gear-hover append functions in `Tooltip.lua`. |
| **TooltipDataProcessor hook** | Preferred hook: `AddTooltipPostCall` for `Enum.TooltipDataType.Item`. |
| **Classic tooltip hook** | Fallback `OnTooltipSetItem` hook on `GameTooltip`, `ItemRefTooltip`, `ShoppingTooltip1`, `ShoppingTooltip2` and `EmbeddedItemTooltip` (`CLASSIC_TOOLTIP_NAMES`). |
| **Append dedupe** | Flag `_SimpleDisenchantTooltipAppended` stores the last appended item id per tooltip frame so refreshes (e.g. Auctionator) do not duplicate lines. |
| **ClearAppendState** | `Tooltip:ClearAppendState()`, hooked to `OnTooltipCleared` and `OnHide`, allows a fresh append. |
| **Hooked flags** | `_SimpleDisenchantTooltipHooked` and `_SimpleDisenchantTooltipClearHooked` prevent double hooking. |

---

## Commands and UI

| Term | Meaning |
| --- | --- |
| **/sdt** | Slash command (`SLASH_SIMPLEDISENCHANTTOOLTIP1`). Prints enabled/disabled status in chat. Registered on `PLAYER_LOGIN`. |
| **Options panel** | `UI/Options.lua`: about panel in the Blizzard Settings canvas, showing the title, version and help text. |
| **Locale key** | Strings in `Locale/enUS.lua`, resolved with `SimpleDisenchantTooltip:T(key, ...)`. |

---

## Tests and scripts

| Term | Meaning |
| --- | --- |
| **Pure Lua test** | Test run with plain `lua tests/<name>.lua`; loads addon files via `dofile` relative to `arg[0]`, no game client. Prints `PASS:` / `FAIL:` lines and counts failures. |
| **Test files** | `test_materials`, `test_pricing`, `test_tooltip`, `test_observed`, `test_observed_levels`, `test_observed_levels_update`, `test_release_meta`, `test_changelog_meta`. |
| **release_meta / changelog_meta** | Pure helpers for version parsing, patch bump, zip naming and Keep a Changelog generation, shared by release scripts and tests. |
| **update_changelog.lua** | Builds a `CHANGELOG.md` section from commit subjects on stdin. |
