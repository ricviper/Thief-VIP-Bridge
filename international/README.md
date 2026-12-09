# Thief VIP Bridge — International Editions

**From Taffers, for Taffers.**

Experimental source editions derived from VIP014-B. Each edition uses the same bridge logic with a different identification prefix. The Brazilian original in [bridge/](../bridge/) remains unchanged.

> **IMPORTANT: Install only ONE language edition at a time.** All editions share the same Lua/RML override paths. Never mix files from different editions.

## Mandatory translation filename prefix

**The translation KPF must begin with the exact prefix assigned to your installed bridge edition (including the underscore), followed by the correct campaign identifier. Otherwise, VIP Bridge will not assign priority to that translation, even when it is enabled in the native mod menu.** The bridge compares the complete expected name, not just its prefix.

| Edition | Required prefix | Workshop example | Standalone example |
| --- | --- | --- | --- |
| [Spanish](ES/) | `ES_` | `ES_3849793366.kpf` | `ES_1MIL_Alcazar_v1.kpf` |
| [Russian](RU/) | `RU_` | `RU_3849793366.kpf` | `RU_1MIL_Alcazar_v1.kpf` |
| [French](FR/) | `FR_` | `FR_3849793366.kpf` | `FR_1MIL_Alcazar_v1.kpf` |
| [German](DE/) | `DE_` | `DE_3849793366.kpf` | `DE_1MIL_Alcazar_v1.kpf` |
| [Italian](IT/) | `IT_` | `IT_3849793366.kpf` | `IT_1MIL_Alcazar_v1.kpf` |
| [Polish](PL/) | `PL_` | `PL_3849793366.kpf` | `PL_1MIL_Alcazar_v1.kpf` |
| [Czech](CS/) | `CS_` | `CS_3849793366.kpf` | `CS_1MIL_Alcazar_v1.kpf` |
| [Japanese](JA/) | `JA_` | `JA_3849793366.kpf` | `JA_1MIL_Alcazar_v1.kpf` |
| [Chinese](ZH/) | `ZH_` | `ZH_3849793366.kpf` | `ZH_1MIL_Alcazar_v1.kpf` |

The Brazilian edition currently uses `CDG_PTBR_`; the proposed `PTBR-CDG_` migration has not been applied to the preserved original.

### Workshop

Use the Steam Workshop item ID, not the campaign title. Example: the Spanish translation for item 3849793366 must be named `ES_3849793366.kpf`.

### Standalone FM

Use the original campaign archive's filename stem (without .zip or .kpf). Replace interior dots with underscores. Example: `fms/endless_rain_1.01.kpf` matches `mods/ES_endless_rain_1_01.kpf` for the Spanish edition. The currently supported filename characters are ASCII letters, digits, underscores, hyphens and dots. Avoid ambiguous normalized names.

## Install and use

1. Close the game and back up existing menu overrides and configuration.
2. Download the two Lua files from **one** language folder above. Copy its `local/menu/lua/` files into the corresponding game directory.
3. Follow the [shared installation guide](../bridge/INSTALL.md) to prepare the local RML override from your own installed game files and enable `-local`. Use your chosen edition's Lua files and prefix instead of the Brazilian examples in that guide.
4. Put a compatible translation KPF in `mods/` using the exact required name.
5. Enable the translation in **Extras > Mods**, apply, then select and load the matching campaign. Switch away and back if it was already loaded.

When changing editions, close the game and replace **both** Lua files together; disable translation packages for other editions to reduce ordinary mod-path conflicts.

## Verification and limitations

The published international Lua files were checked against the Brazilian VIP014-B source: only the prefix literals differ. The international editions have not yet been tested in-game. The bridge handles loading priority, not translation or text encoding. A matching name alone does not establish resource or language compatibility. Other enabled mods can still contribute resources through the ordinary mod path. Custom uber_mod_path preservation, GOG, MCM-free operation and full regression tests remain pending. See the [main README](../README.md) for details.

No proprietary game files, fan missions or translations are included. These are source-only editions with manual installation, not standalone installers.
