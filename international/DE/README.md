# HOME H6 - DE edition

Required filename prefix: DE_

# Thief VIP Bridge - HOME H6 international previews

Install only ONE language edition at a time. Do not use VIP Bridge together with VIP Mod Manager (VMM); both control resource priority. The stable Portuguese/Brazilian v1.1 (VIP014-E) remains unchanged.

| Edition | Required prefix | Workshop example | Local example |
| --- | --- | --- | --- |
| [Russian](RU/) | RU_ | RU_3850240513.kpf | RU_TheBlackParade.kpf |
| [Spanish](ES/) | ES_ | ES_3849793366.kpf | ES_endlessrain.kpf |
| [French](FR/) | FR_ | FR_3849793366.kpf | FR_endlessrain.kpf |
| [German](DE/) | DE_ | DE_3849793366.kpf | DE_endlessrain.kpf |
| [Italian](IT/) | IT_ | IT_3849793366.kpf | IT_endlessrain.kpf |
| [Polish](PL/) | PL_ | PL_3849793366.kpf | PL_endlessrain.kpf |
| [Czech](CS/) | CS_ | CS_3849793366.kpf | CS_endlessrain.kpf |
| [Japanese](JA/) | JA_ | JA_3849793366.kpf | JA_endlessrain.kpf |
| [Chinese](ZH/) | ZH_ | ZH_3849793366.kpf | ZH_endlessrain.kpf |

Use the exact Workshop item ID, or the local ZIP/KPF filename without its extension and with interior dots replaced by underscores. Example: endless_rain_1.01.zip -> RU_endless_rain_1_01.kpf. Supported local filename characters: ASCII letters, digits, underscores, hyphens and dots. Folder names without extensions, spaces and non-ASCII names are not supported by the tested matcher. Avoid normalization collisions. The prefix is a routing convention, not a language detector or conversion tool.

## Installation

1. Close the game. Back up cam_mod.ini and existing local/menu overrides.
2. Download your edition from https://github.com/ricviper/Thief-VIP-Bridge/releases/tag/v0.15.0-preview. Extract its local folder into the game directory containing base.kpf, keeping both Lua files together. No game RML files are required. If upgrading from VIP014-B, restore any prior Bridge-specific RML overrides from your backup; do not delete unrelated mods' files.
3. Keep -local enabled in Steam launch options. For GOG, a shortcut with -local is a possible equivalent, but this release has not been validated on GOG.
4. Place a compatible translation KPF in mods/. Open Extras > Mods, add and enable it, then Apply. Select the corresponding campaign.
5. If a KPF was renamed, remove the old installed entry, add the new one, enable it and Apply; renaming on disk does not update the registered mod identifier. Disable translations belonging to other bridge editions.

To uninstall, close the game and restore your backup or remove only these two Bridge Lua files; remove -local only if no other mod needs it.

## What changed

HOME H6 recalculates priority at main menu startup, campaign selection, before campaign loading, and before and after the native Apply action. It promotes the selected translation and enabled conventional mods while preserving the standard VIP roots. In The Dark Project, it additionally protects original resources against tested subtitle leakage and consults the native HD graphics and remastered sound preferences before promoting those official packs. With no recognized translation active, it restores the native baseline. It does not automatically enable or disable mods, rewrite mod_path, or require external preference storage.

## Validation and limitations

The Russian edition was tested on Windows/Steam with Workshop and manually installed ZIP/KPF campaigns (The Black Parade and Endless Rain), including a Portuguese-content test package deliberately named with RU_. Tests covered campaign switching, restart persistence in H5, H6 startup, native Apply, disabling/re-enabling mods and translations, the BONK sound override, native graphics/audio settings in H4, and observed subtitle isolation. The Tarnished Mirror was exercised in H5. The other eight editions are derived from the exact H6 source with only the matching language prefix changed (including its classification); they have not been separately validated in-game.

GOG, other local campaign naming formats, long resource chains, comprehensive conflicts, and simultaneous different bridge editions remain unvalidated. The official t1fixed package is promoted in The Dark Project when the guard is active; its presence and application were verified on the test installation, but its enabled state is not dynamically detected. The bridge assumes the standard ./res+kpf:/ubermod baseline; custom priority paths are not preserved. For unknown official settings or oversized priority chains, the protection may fall back to native priority (and leakage may recur). Unmatched translations remain in the normal mod path; complete isolation of all possible resources is not guaranteed. The observed RmlUi Leaking Geometry shutdown warning remains unresolved. Do not use alongside VMM or other priority managers.

Check kexengine.log for [CDG VIP HOME H6] STARTUP, SELECT, PRELOAD, APPLY_BEFORE and APPLY_AFTER. Report the campaign name, mod filenames, priority target and observed behavior.

No game files, fan missions or translations are distributed here. Only original Lua bridge code and instructions are included.