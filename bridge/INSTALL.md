# VIP014-B — experimental installation

Tested on Windows, Thief: The Dark Project Remastered 1.1.7314, Kex 4.9, with MCM present. Back up existing menu overrides and configuration files first. Close the game before installation.

## Install

1. Copy the two Lua files from this directory's `local/menu/lua/` into the matching path under your game installation.
2. Obtain `menu/dialog_campaigns.rml` from your own installed `base.kpf` (a ZIP-compatible archive), or inspect an existing local override for compatibility. Save a copy as `local/menu/dialog_campaigns.rml` in the game directory. Do not modify base.kpf.
3. Apply the three minimal edits below to that copy. The complete proprietary game menu is intentionally not redistributed.
4. Enable the engine's local override mechanism (the prototype uses `-local`; for Steam, add it to the game's launch options). Confirm the bridge startup marker in the game log.
5. Install translation KPFs in `mods/`, enable them in Extras > Mods and apply, then select the matching campaign.

### Menu patch

Immediately after the existing campaign.lua script tag, add:

```xml
<script src="lua/cdg_bridge.lua"></script>
```

Inside the body, before the campaign title, insert:

```xml
<div id="cdg_probe" data-model="shock2_mods" style="position: absolute; left: -10000px; width: 1px; height: 1px; overflow: hidden;">
    <div class="cdg_probe_row" data-for="installed_mods" data-attr-modname="it.name" data-attr-enabled="it.enabled" data-class-cdg_enabled="it.enabled"></div>
</div>
```

Change the campaign selection handler from `onclick="campaign.select(element)"` to `onclick="cdg_bridge.select(element)"`.

## Naming

Use the current tested prefix `CDG_PTBR_`. Examples:

- Workshop: `CDG_PTBR_3850240513.kpf`
- Local FM `1MIL_Alcazar_v1.kpf`: `CDG_PTBR_1MIL_Alcazar_v1.kpf`
- Local FM `endless_rain_1.01.kpf`: `CDG_PTBR_endless_rain_1_01.kpf`

The new PTBR-CDG prefix and generic language configuration are not yet implemented. For experimental adaptation to another language, both Lua files must use the same replacement prefix. This is not yet a validated multilingual release.

## Check

Look for `[CDG VIP 014B START]` and `[CDG VIP 014B MENU]` in kexengine.log. The expected translation should be active and the TARGET should begin with its KPF virtual path. Switch campaigns after changing the enabled translation.

## Uninstall

Close the game. Restore your backed-up overrides and configuration if applicable. Remove only files and launch options added specifically for this bridge; retain other mods' files. Do not delete the entire local directory. Restore the previous priority settings if needed.

## Caveats

This is a source-only experimental snapshot, not a packaged installer. Existing custom uber_mod_path values are not preserved by this prototype. Menu conflicts, MCM-free operation, GOG, other languages, direct startup paths and full regression testing remain to be validated. No game binaries, proprietary menu files, fan missions or translations are included.
