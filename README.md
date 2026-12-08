# Thief VIP Bridge

**Universal Fan Mission Translation Loader for Thief: The Dark Project Remastered**

An independent community project by Ric Viper / Conselho dos Guardiões.

## Status: experimental development

The bridge addresses resource priority when a fan mission and its separate translation package are both loaded. It identifies the selected campaign and enabled translation mod through the game's Lua/RmlUi interface, then sets `uber_mod_path` before campaign loading. No modification of the original fan mission or base.kpf is required by the tested external bridge.

## Naming convention

The tested VIP014-B prototype uses `CDG_PTBR_` followed by the Steam Workshop ID or the local campaign filename stem, with interior dots replaced by underscores.

| Campaign | Translation package |
| --- | --- |
| Workshop: The Black Parade | `CDG_PTBR_3850240513.kpf` |
| Workshop: Endless Rain | `CDG_PTBR_3849793366.kpf` |
| Local: `endless_rain_1.01.kpf` | `CDG_PTBR_endless_rain_1_01.kpf` |
| Local: `1MIL_Alcazar_v1.kpf` | `CDG_PTBR_1MIL_Alcazar_v1.kpf` |

The proposed next version will support configurable language/community prefixes, including `PTBR-CDG_`, with legacy compatibility. This is not yet implemented or tested.

## Intended player workflow

Install the bridge once, place local campaigns in `fms/` (or subscribe via Steam Workshop), place compatible translation KPFs in `mods/`, enable the translation through Extras > Mods, then select and load the campaign. The bridge is not a translator and does not supply campaign content.

## Test history

- VIP013-E: Steam Workshop translation priority and MCM startup integration tested on Windows.
- VIP014-B: local Endless Rain with campaign metadata verified in logs; Alcazar without campaigninfo.json successfully entered gameplay, and the maintainer subsequently reported success after correcting the translation filename. Final Alcazar priority log verification pending.
- GOG, MCM-free operation, multilingual configuration, and full regression testing remain pending.

## Known limitations

The prototype assumes the standard `uber_mod_path` baseline and does not preserve custom priority paths. Local names are currently restricted to simple ASCII letters, digits, underscores, hyphens and dots; dot normalization may collide. Other enabled packages may still contribute resources through normal mod paths. The game may require switching campaigns to apply changes. Compatibility with future game updates is not guaranteed. Do not install experimental scripts over existing menu overrides without checking conflicts and backing them up.

## Roadmap

- Preserve and publish the verified prototype source and reproducible installation instructions.
- Add configurable language prefixes and explicit conflict handling.
- Test Workshop/local switching, disabled translations, MCM-free startup and GOG.
- Provide reversible installation without redistributing proprietary game files.

## Credits and license

Developed by Ric Viper / Conselho dos Guardiões. Thanks to the Thief modding community, including Aftonstjarna for MCM and community research, which informed the investigation. This independent project is not affiliated with Nightdive Studios. The repository license applies to original project code only, not the game, fan missions or third-party mods.

Source and installation packages are not yet published. Contributions and reproducible test reports are welcome.
