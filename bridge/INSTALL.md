# Thief VIP Bridge v1.1 (VIP014-E) — installation guide

[Download v1.1](https://github.com/ricviper/Thief-VIP-Bridge/releases/tag/v1.1) · [Guia em português](INSTALL-PTBR.md)

1. Close Thief. In Steam, open **Manage → Browse local files**. Use the folder containing `base.kpf`.
2. Back up existing overrides in `local/menu`. Copy the release ZIP’s `local` folder into the game folder. Keep both Lua files from the same package. Install only one bridge edition and use only one priority manager at a time.
3. Add `-local` to the game's Steam launch options and keep it enabled when using the Bridge.
4. Install the original fan mission. Put the matching translation KPF in `mods` without unpacking it. Open **Extras → Mods**, enable the translation, apply changes, and load the campaign. If it is already loaded, switch away and back.

No manual changes to `dialog_campaigns.rml`, `base.kpf`, or `cam_mod.ini` are needed in the tested setup.

## Package names

The Bridge picks the highest-ranked enabled match: **`PT_` → `PTBR_` → `PTBR-CDG_`**. Conselho packages use `PTBR_`, e.g. `PTBR_3850240513.kpf` (The Black Parade) and `PTBR_3849793366.kpf` (Endless Rain). Existing `PTBR-CDG_` packages still work. Keep only one enabled copy per campaign. The old `CDG_PTBR_` fallback from v1.0 is not recognized in v1.1.

Use the exact Workshop item ID. For local FMs, the code recognizes the campaign filename stem with interior dots replaced by underscores, but local FMs have not been validated in this release.

Check `kexengine.log` for `[CDG VIP 014E START]` / `[CDG VIP 014E MENU]`: `TARGET` starts with the active translation path or returns to `./res+kpf:/ubermod` when no translation is enabled.

To uninstall, close Thief and restore your backup or remove only the supplied Lua files. Remove `-local` only if no other mod uses it.

**Validated:** Windows/Steam with The Black Parade and Endless Rain from Steam Workshop. GOG and local FMs still require separate validation. The international previews are unchanged.
