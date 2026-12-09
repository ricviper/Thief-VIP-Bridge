# Multiple KPF promotion

Confirmed command from the hybrid session on 2026-12-09 at 19:46:03:

```ini
uber_mod_path kpf:/mods/PTBR-CDG_3850240513+kpf:/mods/thiefee+./res+kpf:/ubermod
```

The experimental patch was based on VIP014-C. In both Lua entry points, the normal baseline was extended only for workshop:3850240513. The existing enabled translation detection and ranking were retained. Illustrative addition in startup promote(doc, name):

```lua
local base = "./res+kpf:/ubermod"
if tostring(name) == "workshop:3850240513" then
    base = "kpf:/mods/thiefee+" .. base
end
```

The menu counterpart uses the existing fm variable instead of name. The existing translation logic prepends the enabled matching translation path to base. The observed run used the startup hook; manual menu counterpart was installed but not independently verified.

This is evidence of simultaneous priority assignment and maintainer-observed partial HD plus PT-BR, not proof of arbitrary multi-mod compatibility. HD is forced for the target ID in this prototype, not independently gated by an HD toggle. Do not use this fragment as a standalone installer. The stable release remains unchanged.

Future Studio: ordered campaign-specific profiles, conflict inspection, dependency analysis, reversible backups, bounded path budgets, diagnostics and shareable recipes referencing locally installed assets. VIP Room consolidation and universal bridge remain proposals.
