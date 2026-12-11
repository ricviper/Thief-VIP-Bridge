# Thief VIP Bridge

**Dynamic, campaign-aware resource load priority manager for Thief: The Dark Project Remastered**

Originally developed for fan mission translations, with potential applications beyond localization.

An independent community project by Ric Viper / Conselho dos Guardiões.

## Status: Brazilian v1.0 released; international editions experimental

> **Compatibility notice (2026-12-11):** Brazilian Bridge v1.0 (VIP014-C) recognizes **PTBR-CDG_** first and **CDG_PTBR_** as a legacy fallback. **PT_ is not supported in the published v1.0 ZIP.** If a compatible translation uses PT_, close the game and rename only that prefix to PTBR-CDG_, keeping the campaign identifier and .kpf extension unchanged. Do not unpack the KPF or keep duplicate copies. PT_ support is planned for a future validated update.

> **Atenção — compatibilidade de prefixos (11/12/2026):** a VIP Bridge v1.0 brasileira (VIP014-C) reconhece **PTBR-CDG_** como padrão e **CDG_PTBR_** como alternativa legada. O prefixo curto **PT_ ainda não é reconhecido por esta versão**. Caso tenha recebido um KPF compatível com o nome PT_, feche o jogo e renomeie somente o prefixo para PTBR-CDG_, mantendo o ID ou nome normalizado da FM e a extensão .kpf. Não descompacte, não altere os recursos internos e não mantenha cópias duplicadas. O suporte a PT_ está em preparação e depende de validação antes da publicação.

The bridge addresses resource priority when a fan mission and its separate translation package are both loaded. It identifies the selected campaign and enabled translation mod through the game's Lua/RmlUi interface, then sets `uber_mod_path` before campaign loading. No modification of the original fan mission or base.kpf is required by the tested external bridge.

## Beyond translations

The core mechanism is a campaign-aware resource priority bridge: it associates an enabled resource package with the selected fan mission and promotes its virtual path through `uber_mod_path` before campaign loading. The bridge does not interpret or translate the package contents.

The official Brazilian edition remains focused on localization. Developers are welcome to fork and adapt the original code for other purposes, such as campaign-specific texture or audio packs, independent fixes, accessibility resources, or alternative mod-priority strategies. These are not supported features of the stable release. A preliminary hybrid experiment has demonstrated simultaneous PT-BR and partial official HD asset loading in The Black Parade on Windows/Steam; see the research notebook below. Adaptations may require changes to package identification, conflict handling and resource loading, as well as independent testing. The existing license applies to the original bridge code; third-party assets remain subject to their own terms.

## Research & Experiments

[Read the research notebook](research/README.md) — December 9, 2026: resource priority, failed experiments, resource masking, multiple KPF promotion, partial HD compatibility and MCM observations. Includes timestamped log excerpts, evidence limitations and follow-up tests. Experimental findings do not change the stable release or establish universal compatibility.

## Downloads / Instalação PT-BR

**[Brazilian main edition — v1.0](https://github.com/ricviper/Thief-VIP-Bridge/releases/tag/v1.0)

[Alternative international preview editions](https://github.com/ricviper/Thief-VIP-Bridge/releases/tag/v0.14.0-preview)**

**[Guia de instalação em português brasileiro — VIP014-C](bridge/INSTALL-PTBR.md)**

Brazilian VIP014-C uses `PTBR-CDG_` with `CDG_PTBR_` as a legacy fallback. The maintainer approved VIP014-C in a clean installation and alongside MCM. Full regression and GOG testing remain pending. For the Brazilian v1.0 ZIP, extract the supplied local folder, add -local on Steam, install compatible KPFs in mods/, and enable them in the native Mods menu. No manual dialog_campaigns.rml patch is required in the tested Workshop scenario. On 2026-12-11, a clean-config/save retest verified correct VIP selection for The Black Parade and Endless Rain without a local RML file or a new crash. One earlier access violation remains unexplained. International previews and other scenarios are not covered by this result.

## International editions

[Choose your language edition and read the installation instructions](international/README.md).

**Install only ONE bridge language edition at a time.** Each translation KPF must begin with the prefix corresponding to the installed edition, followed by the exact Workshop ID or normalized local FM filename stem. An incorrect prefix or identifier prevents VIP priority assignment, even if the mod is enabled.

Nine experimental editions are available: Spanish (ES_), Russian (RU_), French (FR_), German (DE_), Italian (IT_), Polish (PL_), Czech (CS_), Japanese (JA_) and Chinese (ZH_). Both Lua files in each edition have been verified against the VIP014-B source with only the prefix changed. In-game international testing remains pending. The original VIP014-B source remains available in bridge/; the Brazilian VIP014-C v1.0 source is in experimental/VIP014-C/.

## Naming convention

The tested VIP014-B prototype uses `CDG_PTBR_` followed by the Steam Workshop ID or the local campaign filename stem, with interior dots replaced by underscores.

| Campaign | Translation package |
| --- | --- |
| Workshop: The Black Parade | `CDG_PTBR_3850240513.kpf` |
| Workshop: Endless Rain | `CDG_PTBR_3849793366.kpf` |
| Local: `endless_rain_1.01.kpf` | `CDG_PTBR_endless_rain_1_01.kpf` |
| Local: `1MIL_Alcazar_v1.kpf` | `CDG_PTBR_1MIL_Alcazar_v1.kpf` |

Separate international editions use fixed language prefixes. The Brazilian VIP014-C v1.0 implements `PTBR-CDG_` and legacy fallback; use the Portuguese guide above for that release. The examples in this section describe the historical VIP014-B prototype.

## Quick tutorial: applying a translation

> This guide describes the tested VIP014-B prototype. The experimental source is available in [bridge/](bridge/). Follow the [installation guide](bridge/INSTALL.md) once; no per-campaign bridge edits are intended. A packaged installer is not yet available.

1. Install the fan mission through Steam Workshop, or place its original ZIP/KPF in the game's `fms/` directory.
2. Place the compatible translation KPF in `mods/`, using the naming convention above.
3. In the game, open **Extras > Mods**, enable the translation and apply the changes.
4. Select and load the corresponding fan mission. If it was already loaded, switch campaigns and return.

The original campaign remains untouched.

### Reusing an existing Thief Gold translation

Existing NewDark/Thief Gold fan mission translations can be adapted for Remastered; translators do not necessarily need to start from scratch.

1. Extract the existing translation into a working directory. Keep only the translated resources needed for the target campaign, such as `books/`, `strings/`, `intrface/` and translated maps.
2. Compare them against the target FM version and Remastered resource layout. Preserve relative paths, language directories, string keys and mission numbers. Remove Gold-specific installer files and incompatible engine overrides. Check text encoding, accents, fonts, subtitles and changed content individually; renaming an old ZIP alone is not a guaranteed conversion.
3. Add a `modinfo.json` at the archive root, for example:

   ```json
   {
     "title": "Alcazar - Translation",
     "author": "Your translation team",
     "version": "1.0",
     "description": "Fan mission translation for Thief Remastered"
   }
   ```

4. ZIP the contents of the working directory (not the containing directory), then rename the archive to a genuine `.kpf` filename:

   ```text
   CDG_PTBR_1MIL_Alcazar_v1.kpf
   ├── modinfo.json
   ├── books/
   ├── strings/
   └── intrface/
   ```

5. Follow the player steps above and test objectives, difficulty labels, books, maps and subtitles in-game. For Workshop releases use the Workshop item ID instead of the local archive stem. Only distribute translations you have permission to share.

The bridge handles resource priority, not automatic translation conversion. The example uses the current prototype prefix; separate international editions use their corresponding fixed prefixes.

## Test history

- VIP013-E: Steam Workshop translation priority and MCM startup integration tested on Windows.
- VIP014-B: local Endless Rain with campaign metadata verified in logs; Alcazar without campaigninfo.json successfully entered gameplay, and the final session log confirmed active=true and successful priority assignment after correcting the translation filename (December 8, 2026, 20:28). The maintainer reported success.
- VIP014-C: maintainer reports successful tests in a clean installation without MCM and alongside MCM. GOG, international edition gameplay tests, and full regression testing remain pending.

## Known limitations

The prototype assumes the standard `uber_mod_path` baseline and does not preserve custom priority paths. Local names are currently restricted to simple ASCII letters, digits, underscores, hyphens and dots; dot normalization may collide. Other enabled packages may still contribute resources through normal mod paths. The game may require switching campaigns to apply changes. Compatibility with future game updates is not guaranteed. Do not install experimental scripts over existing menu overrides without checking conflicts and backing them up.

## Roadmap

- Original VIP014-B Lua source and manual installation guide published; packaged installer pending.
- Separate international source editions published; validate in-game and add explicit conflict handling.
- Test Workshop/local switching, disabled translations, MCM-free startup and GOG.
- Provide reversible installation without redistributing proprietary game files.

## Credits and license

Developed by Ric Viper / Conselho dos Guardiões. Thanks to the Thief modding community, including Aftonstjarna for MCM and community research, which informed the investigation. This independent project is not affiliated with Nightdive Studios. The repository license applies to original project code only, not the game, fan missions or third-party mods.

Experimental Lua source and manual installation instructions are published in [bridge/](bridge/). Manual ZIP packages are available in Releases; no automated installer is available yet. Contributions and reproducible test reports are welcome.
