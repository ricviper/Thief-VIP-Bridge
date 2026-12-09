# Resource priority

The inspected cam_mod.ini documents the search order: uber_mod_path > active FM directory > mod_path > resname_base (and related paths). It also documents 63 paths combined for uber_mod_path and mod_path. This is documented intent, not a trace of every asset lookup.

Baseline: `uber_mod_path ./res+kpf:/ubermod`.

The official HD package was already listed in mod_path. Static addition to uber_mod_path was recognized at startup but did not consistently produce HD visuals. One failed run was explicitly confounded by an older VIP hook resetting the path. The later HD-only hook also produced inconsistent visual results despite successful command execution.

The hybrid proof of concept uses the stable VIP014-C selection hook and enabled-translation probe (shock2.mods_enable("") / RmlUi data model), adding the official HD path for the exact Workshop ID. The command runs after the original thief.select_campaign call, before observed campaign mounting. This timing and probe may matter, but neither is isolated as the causal factor.

Open questions: duplicate KPF mounting, cache invalidation, native HD toggle, lookup differences by resource type, custom priority preservation. Investigate path length limits separately: a 255-character mod_path constraint has been discussed in community tooling; do not assume identical limits for uber_mod_path without measurement. A managed single VIP directory is a proposed architecture, not implemented or validated.
