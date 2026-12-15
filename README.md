# Thief VIP Bridge

**Dynamic, campaign-aware resource load priority manager for Thief: The Dark Project Remastered**

Originally developed for fan mission translations, with potential applications beyond localization.

An independent community project by Ric Viper / Conselho dos Guardiões.

## Status: v1.1 (VIP014-E)

Validated on Windows/Steam with The Black Parade and Endless Rain from Steam Workshop. GOG and local FMs are not yet validated in this release. International HOME H6 previews are published separately; the Brazilian v1.1 release remains unchanged.

The bridge addresses resource priority when a fan mission and its separate translation package are both loaded. It identifies the selected campaign and enabled translation mod through the game's Lua/RmlUi interface, then sets `uber_mod_path` before campaign loading. No modification of the original fan mission or base.kpf is required by the tested external bridge.

## Beyond translations

The core mechanism is a campaign-aware resource priority bridge: it associates an enabled resource package with the selected fan mission and promotes its virtual path through `uber_mod_path` before campaign loading. The bridge does not interpret or translate the package contents.

The official Brazilian edition remains focused on localization. Developers are welcome to fork and adapt the original code for other purposes, such as campaign-specific texture or audio packs, independent fixes, accessibility resources, or alternative mod-priority strategies. These are not supported features of the stable release. A preliminary hybrid experiment has demonstrated simultaneous PT-BR and partial official HD asset loading in The Black Parade on Windows/Steam; see the research notebook below. Adaptations may require changes to package identification, conflict handling and resource loading, as well as independent testing. The existing license applies to the original bridge code; third-party assets remain subject to their own terms.

## Research & Experiments

[Read the research notebook](research/README.md) — December 9, 2026: resource priority, failed experiments, resource masking, multiple KPF promotion, partial HD compatibility and MCM observations. Includes timestamped log excerpts, evidence limitations and follow-up tests. Experimental findings do not change the stable release or establish universal compatibility.

## Download and guides

- [Thief VIP Bridge v1.1](https://github.com/ricviper/Thief-VIP-Bridge/releases/tag/v1.1)
- [Guia de instalação em português](bridge/INSTALL-PTBR.md) · [English installation guide](bridge/INSTALL.md)
- [International HOME H6 previews](https://github.com/ricviper/Thief-VIP-Bridge/releases/tag/v0.15.0-preview)

## International editions

[Choose your language edition and read the installation instructions](international/README.md).

**Install only ONE bridge language edition at a time.** Each translation KPF must begin with the prefix corresponding to the installed edition, followed by the exact Workshop ID or normalized local FM filename stem. An incorrect prefix or identifier prevents VIP priority assignment, even if the mod is enabled.

Nine international HOME H6 previews are available: Spanish (ES_), Russian (RU_), French (FR_), German (DE_), Italian (IT_), Polish (PL_), Czech (CS_), Japanese (JA_) and Chinese (ZH_). RU was tested on Steam/Workshop and local ZIP/KPF campaigns. The other eight editions are prefix-only adaptations and await independent in-game validation. See the international guide for evidence and limitations. The Brazilian VIP014-E sources under bridge/ and stable v1.1 release remain unchanged. Do not use VIP Bridge together with VIP Mod Manager (VMM).

## Naming convention

v1.1 picks the highest-ranked enabled match for the selected campaign: `PT_` → `PTBR_` → `PTBR-CDG_`. Conselho downloads use `PTBR_` followed by the exact Workshop item ID, e.g. `PTBR_3850240513.kpf` and `PTBR_3849793366.kpf`. Existing `PTBR-CDG_` translations stay compatible. `CDG_PTBR_` is no longer recognized. Use one copy per campaign.

## Quick tutorial: applying a translation

> Follow the [installation guide](bridge/INSTALL.md) once. Keep `-local` enabled and use the two Lua files included in the release ZIP.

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
   PTBR_1MIL_Alcazar_v1.kpf
   ├── modinfo.json
   ├── books/
   ├── strings/
   └── intrface/
   ```

5. Follow the player steps above and test objectives, difficulty labels, books, maps and subtitles in-game. For Workshop releases use the Workshop item ID instead of the local archive stem. Only distribute translations you have permission to share.

The bridge handles resource priority, not automatic translation conversion. The example uses the Conselho prefix; separate international editions use their corresponding fixed prefixes.

## Test history

- VIP013-E: Steam Workshop translation priority and MCM startup integration tested on Windows.
- VIP014-B: local Endless Rain with campaign metadata verified in logs; Alcazar without campaigninfo.json successfully entered gameplay, and the final session log confirmed active=true and successful priority assignment after correcting the translation filename (December 8, 2026, 20:28). The maintainer reported success.
- VIP014-C: maintainer reports successful tests in a clean installation without MCM and alongside MCM. GOG, international edition gameplay tests, and full regression testing remain pending.

- VIP014-E: tested prefix order and fallback, cold restart, campaign switching, and restoration of the default path with translations disabled on Steam/Workshop.

## Known limitations

The prototype assumes the standard `uber_mod_path` baseline and does not preserve custom priority paths. Local names are currently restricted to simple ASCII letters, digits, underscores, hyphens and dots; dot normalization may collide. Other enabled packages may still contribute resources through normal mod paths. The game may require switching campaigns to apply changes. Compatibility with future game updates is not guaranteed. Do not install experimental scripts over existing menu overrides without checking conflicts and backing them up.

## Roadmap

- Separate international source editions published; validate in-game and add explicit conflict handling.
- Test Workshop/local switching, disabled translations, MCM-free startup and GOG.
- Provide reversible installation without redistributing proprietary game files.

## Credits and license

Developed by Ric Viper / Conselho dos Guardiões. Thanks to the Thief modding community, including Aftonstjarna for MCM and community research, which informed the investigation. This independent project is not affiliated with Nightdive Studios. The repository license applies to original project code only, not the game, fan missions or third-party mods.

Lua source and manual installation instructions are published in [bridge/](bridge/). Manual ZIP packages are available in Releases; no automated installer is available yet. Contributions and reproducible test reports are welcome.
