# Changelog

## 3.1.2 — 2026-12-19

- Preserve disabled specialization settings when Retail temporarily reports incomplete or duplicate specialization IDs.
- Read legacy AceDB settings from the current character’s entry; keep settings already saved by standalone builds.

## 3.1.1 — 2026-12-15

- Declare compatibility with Retail 12.0.0, 12.0.1, 12.0.5, 12.0.7, 12.1.0, 12.1.5, 12.1.7 and 12.2.0 (PTR).
- Record maintainer-reported client testing across the 12.0–12.2.0 range; later patches remain unverified.
- No runtime Lua changes from 3.1.0.

## 3.1.0

- Target Retail 12.1.7; modern specialization APIs.
- Preserve specialization preferences when the available specialization list changes.
- Skip mounted players and unknown/restricted auras; avoid redundant toggling.
- Make sheath sound muting opt-in and stop muting when disabled.
- Add Lua syntax and state regression checks.

- Restore original author credit and GPLv3 license.
