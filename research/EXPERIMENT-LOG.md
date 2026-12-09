# Experiment log — Black Parade HD

Date: 2026-12-09. Windows, Steam Workshop item 3850240513, TheBlackParade_1.1.1.zip. Official HD package: mods/thiefee.kpf (not the root thiefee.kpf).

| Test | Setup | Observation / evidence |
|---|---|---|
| HD-002A first run | Static HD priority, existing German VIP014-B hook | Failed visually; log at 18:46:53 explicitly reset uber_mod_path to ./res+kpf:/ubermod. Invalid isolation test. |
| HD-002A repeat | Removed -local, static HD priority | Classic appearance; startup log at 19:06:23 recognized requested path; no explicit later reset found in filtered log. |
| HD-002B | HD-only Lua hook after thief.select_campaign | At 19:09:15 command executed successfully, but no expected visual change. |
| HD-003 | Entire FM mesh directory masked, HD bridge | Maintainer observed HD scenery/statues and one HD beggar, invisible soldiers and a deformed floating-clothing character. |
| HD-004 | 71 matching direct mesh BINs moved out of extracted FM | Maintainer observed HD doors, brickwork, statues and some guards; other guards remained classic. Active archive provenance was not consistently verified. |
| HD-005/006 | Restore PT-BR bridge, then HD-only bridge; remove Workshop backups | Maintainer reported classic appearance without HD promotion, then HD with HD-only bridge and English text. Later HD-only run was classic again. These runs do not establish a controlled masking requirement. |
| HD-008 (hybrid script tagged HD007) | PT-BR + HD promotion, MCM installed | At 19:46:03 log confirmed both paths; maintainer reported HD and translated text. Active ZIP inspection counted 385 direct mesh BINs, matching original inventory. |

## Key evidence (local time, abbreviated original log excerpts)

```text
18:46:53 [stdout] - setting 'uber_mod_path' to './res+kpf:/ubermod'
18:46:53 [rmlui] - [CDG VIP 014B START] FM=workshop:3850240513 TARGET=./res+kpf:/ubermod
19:09:15 [rmlui] - [VIP HD002B] AFTER_SELECT FM=workshop:3850240513 TARGET=kpf:/mods/thiefee+./res+kpf:/ubermod ok=true result=nil
19:46:03 [rmlui] - [VIP HD007 HYBRID START] ROW kpf:/mods/PTBR-CDG_3850240513 enabled=true
19:46:03 [stdout] - setting 'uber_mod_path' to 'kpf:/mods/PTBR-CDG_3850240513+kpf:/mods/thiefee+./res+kpf:/ubermod'
19:46:03 [rmlui] - [VIP HD007 HYBRID START] FM=workshop:3850240513 TARGET=kpf:/mods/PTBR-CDG_3850240513+kpf:/mods/thiefee+./res+kpf:/ubermod
```

Archive inspection immediately before hybrid installation: FM BIN=385; MATCH=71. After successful run: FM BIN=385. No FM archive edits were performed during hybrid installation. No full archive hash comparison or per-resource runtime trace was captured. The observed success is therefore not proof that every model or texture works or that the archive is byte-identical to the distribution.

Next: repeat cold starts and manual campaign switches with identical archive hashes, same save/scene and settings; compare stable, HD-only and hybrid hooks; test with/without MCM; record visual evidence and missing/deformed assets.
