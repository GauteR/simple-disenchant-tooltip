# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Optional Blazon colour tokens: tooltip and chat colours resolve from the Blazon addon when installed (`Config.USE_BLAZON_COLORS`), with the previous colours as fallback. Needs Blazon 0.5.0 or newer.

### Removed

- Options page (About panel). The addon has no settings; configuration stays in `Config.lua`.

### Fixed

- Show 'Cannot be disenchanted' for all Enchanting-crafted wands in Forever (matched by item name and Forever item IDs), including Lesser/Greater Mystic Wand.

## [1.4.0] - 2026-12-29

### Added

- optional Blazon colour tokens for tooltip colours (v1.4.0) (#31)

### Changed

- update skills
- sync agent skills and rules

## [1.3.1] - 2026-12-23

### Changed

- bump version to 1.3.1
- sync agent skills and rules
- rewrite README in plain language and align with code

## [1.3.0] - 2026-12-09

### Changed

- bump v1.3.0
- add PR skill
- synced skills and rules
- add GLOSSARY.md
- Remove Options page (#30)
- Create test.yml

## [1.2.2] - 2026-12-06

### Changed

- Show 'Cannot be disenchanted' for all Enchanting-crafted wands (#28)
- Refresh ObservedLevels from BootyBayBroker (v1.2.1) (#29)
- Add on-demand ObservedLevels updater from saved BootyBayBroker page (#27)

## [1.2.0] - 2026-11-21

### Changed

- Use observed disenchant results over item-level bands (#25)
- Update CHANGELOG.md
- Release scripts: never upload to CurseForge/Wago (#24)

## [1.1.5] - 2026-11-19

### Changed

- Never upload to CurseForge/Wago from release scripts; packager always runs with -d.
- update CHANGELOG for v1.1.5
- bump to 1.1.5
- Show 'Cannot be disenchanted' for Enchanting wands instead of outcomes and value. (#23)

## [1.1.4] - 2026-11-17

### Changed

- Bump Config.VERSION to 1.1.4. (#21)
- Add Keep a Changelog and generate it from commits on release. (#20)
- Create GitHub releases with gh changelog notes from release scripts. (#19)

## [1.1.3] - 2026-11-16

### Changed

- Prefer TSM DBMarket for Disenchant unit prices with Auctionator fallback. (#18)
- Pad only lower denominations in Disenchant money (#17)
- Pad silver and copper with leading zeros in Disenchant money. (#15)
- Prevent duplicate DE tooltip lines on Auctionator refresh. (#16)
- Push release version tags to origin after ensuring them. (#14)

## [1.1.0] - 2026-11-16

### Changed

- Clamp DE outcomes for Forever gear outside Vanilla item levels (#13)
- Create annotated version tag on real releases when missing. (#12)
- Fix release zip fallback for CurseForge uploads (#11)

## [1.0.0] - 2026-11-16

### Changed

- update toc
- Update README.md
- Rename addon to simple-disenchant-tooltip and add MIT license (#10)
- Bump Config.VERSION to 1.0.0
- Update README.md
- Update README.md
- Update README.md
- Add project README and CurseForge description (#9)
- Show most-likely Disenchant value with white money. (#8)
- Add Disenchant total line on gear tooltips. (#7)
- forventet AH-verdi på DE-outcomes via Auctionator (#5)
- topp 2 kilder og alle item-utfall med farge (#4)
- Substitute Config.VERSION into TOC on publish-local (#3)
- prosentvise DE-utfall på gear og materialer (#2)
- disable loading text
- updated texts
- add BigWigs release scripts and docs
- add publish-local.sh for Git Bash
- Merge pull request #1 from GauteR/feature/tooltip-sources
- initial repository

### Fixed

- avoid nil global outcome before AppendOutcomes loop (#6)
