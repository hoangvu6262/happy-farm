# Asset Inventory and Licenses

This file tracks asset files, their source, and their release-readiness. An
attribution record must not be treated as applying to a local file until that
mapping has been verified.

## Unmapped Attribution Records

The following records existed before the local files were audited. Their source
pages and licenses still need to be matched to specific files in this project.

"Cute Stylized Pig Low Poly Game Ready" (https://skfb.ly/pFLnu) by 3Dima is licensed under Creative Commons Attribution (http://creativecommons.org/licenses/by/4.0/).
"fantasy pig animation" (https://skfb.ly/pOA78) by blam is licensed under Creative Commons Attribution (http://creativecommons.org/licenses/by/4.0/).

## PIG-001 — Spotted Pig

- File: assets/animals/pigs/pig_spotted.glb
- Format: GLB
- Species: Pig
- Rigged: Yes
- Skeleton3D: Yes
- AnimationPlayer: Yes
- Status: Available, pending visual validation
- Source and license: Pending documentation

### Available Animations

| Animation | Loop   | Usage            |
| --------- | ------ | ---------------- |
| Idle01    | Linear | Alternative idle |
| idle      | Linear | Default idle     |
| walk      | Linear | Walking          |
| run       | Linear | Running          |
| attack    | None   | Unused           |
| hit       | None   | Unused           |
| Death     | None   | Final pose sampled for lying down |

### Missing Animations

- Eat
- Drink
- Sleep
- Play
- Mud bath

### Integration Rules

- Reuse the existing skeleton and animations.
- Preserve original animation names.
- Do not recreate existing animations.
- Use idle as a temporary fallback for unavailable animations.
- Keep the imported model separate from gameplay logic.
- Support adult and baby variants using configurable scale.
- Verify model orientation, collision and animation playback before integration.

## BLDG-001 — Barn

- File: assets/buildings/barn.glb
- Format: GLB
- Status: Available, pending visual validation
- Source and license: Not documented; do not include in a release until verified
- Organization decision: Kept in place to avoid breaking future or external references; new barn assets belong under assets/buildings/barns/barn_01/

## ENV-001 — Quaternius Nature Pack

- Files: assets/environment/quaternius_nature/
- Pack name in bundled license: Ultimate Platformer Pack
- Creator: Quaternius (@Quaternius)
- License: CC0 1.0 Universal / Public Domain Dedication
- License evidence: assets/environment/quaternius_nature/License.txt
- Status: License verified from the bundled license file

## Golden Harvest – Rustic Hay Bales

- Source: [Sketchfab model page](https://sketchfab.com/3d-models/golden-harvest-rustic-hay-bales-7436214250ae43cc92cc8fc6b8a71089)
- Creator: [mana5677](https://sketchfab.com/mana5677)
- License: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)
- Evidence: Embedded metadata in the supplied `golden_harvest__rustic_hay_bales.glb` matches the source URL.
- Project file: `assets/props/feed/golden_harvest__rustic_hay_bales.glb`.
- Attribution record: [Sketchfab record](../assets/licenses/sketchfab/golden_harvest_rustic_hay_bales.md)

## Feeding Trough and Farm Props Pack

Creator, source, and license are recorded in `asset.extras` in each Sketchfab GLB.

- [Feeding Trough. Low poly and game-ready.](https://sketchfab.com/3d-models/feeding-trough-low-poly-and-game-ready-18d5d6a265214b689f6065d4139fbb6a) by [Hakan Unlu](https://sketchfab.com/hakan3d), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
  Project file: `assets/props/troughs/feeding_trough._low_poly_and_game-ready..glb`.
- [LOW POLY FARM & VILLAGE/MEDIEVAL WOOD ASSET PACK](https://sketchfab.com/3d-models/low-poly-farm-villagemedieval-wood-asset-pack-e440b93204c24a8481fb23265673afe7) by [Ksatta](https://sketchfab.com/Ksatta), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
  Project file: `assets/props/low_poly_farm__villagemedieval_wood_asset_pack.glb`.

## Farm Buildings and Farmer

| Project file | Source | License |
| --- | --- | --- |
| `assets/buildings/farmer-house/prehistoric_house_asparn.glb` | [Prehistoric house (Asparn), Mario_Wallner](https://sketchfab.com/3d-models/prehistoric-house-asparn-14b8bed45b1740c89622be5dba7904a5) | [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/), noncommercial prototype only |
| `assets/buildings/storage/medieval_warehouse.glb` | [Medieval Warehouse, timowes](https://sketchfab.com/3d-models/medieval-warehouse-570438bab7f94bbba71fb86b8a89bde6) | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |
| `assets/farmers/Farmer by Quaternius - 7pn3R6hPvE.glb` | [Farmer, Quaternius](https://poly.pizza/m/7pn3R6hPvE) | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) |

The house and warehouse source and license details are embedded in their GLBs.
The house is a 54 MB scan and should be replaced before any commercial release.

## Archived Field, Grass and Stones

`field_and_garden.glb` was removed from the active asset directory.
[Field and Garden by Dominik Hagmann](https://sketchfab.com/3d-models/field-and-garden-2a0e1033e935452cb03d17c50fb12807),
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) per embedded metadata.

`field.glb` was removed from the active asset directory.
[Field by Forest Run Forever](https://sketchfab.com/3d-models/field-2d0f3ccc3a5f4576ab40b9d4bb80cf56),
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) per embedded metadata.

| Archived file | Source | License |
| --- | --- | --- |
| `grass (1).glb` | [Grass by Cosmic_dust](https://sketchfab.com/3d-models/grass-f2f2bddb2728483a9105c5f5114eb15e) | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |
| `stones_and_grass.glb` | [Stones And Grass by grewe.juergen](https://sketchfab.com/3d-models/stones-and-grass-e73544a280c6418f918402d3e131e05b) | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |
| `grass.glb` | [grass by Georgeous](https://sketchfab.com/3d-models/grass-674d42354f6348a7a85fc06a7f004db5) | Sketchfab Standard per embedded metadata |

Sources and license names were recorded from the GLB metadata.

## Farm & Harvest

The current crop plots, apple trees, well, scarecrow, and hay bales use the
free Avramania pack in `assets/environment/Farm_Harvest/glTF/`.
The [bundled license](../assets/environment/Farm_Harvest/License.txt) identifies
the pack as CC0 1.0. The farmhouse and warehouse models remain in the asset
inventory and are unused in the current scene.

## Nature & Terrain and Village Builder

The farm uses Avramania's cottage, village wells, market stall, trees, bridge,
water plants, rocks, and small plants from these two free packs. Both bundled
licenses specify CC0 1.0.
[Nature & Terrain license](../assets/environment/Nature_Terrain/License.txt) ·
[Village Builder license](../assets/environment/Village_Builder/License.txt).

## Farm Tools

Avramania's Props, Tools & Fencing pack lives at
`assets/props/props_tools_fencing/`. A wheelbarrow, shovel, feed sack, crate,
and rope coil appear as decoration in the farm scene.
The [bundled license](../assets/props/props_tools_fencing/License.txt) specifies CC0 1.0.

## Food & Market

The village stall uses produce and a grain sack from
`assets/props/Food_Market/glTF/`. The farmer carries the same sack during
trough refill trips. The Avramania free pack is
[CC0 1.0](../assets/props/Food_Market/License.txt).

## Interface

- [UI Pack – Adventure by Kenney](https://kenney.nl/assets/ui-pack-adventure) provides the button, panel and progress bar graphics in `assets/ui/buttons/` and `assets/ui/panels/`. [Bundled CC0 license](../assets/ui/kenney_ui-pack-adventure/License.txt).
- [Seedling UI Farming Expansion by kitakitsksi / Project Genesis](https://kitakitsksi.itch.io/seedling-free-farming-ui-mini-sample) provides the heart, sun and moon icons in `assets/ui/icons/`. The original PNGs are used at reduced display sizes. [Bundled CC BY 4.0 license](../assets/ui/seedling-farming-expansion/LICENSE.md).

## Audio

| Project file | Source | License |
| --- | --- | --- |
| `assets/audio/animals/pig_oink.mp3` | [Oink.mp3 by awr1001](https://freesound.org/people/awr1001/sounds/473519/) | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) |
| `assets/audio/feed_pour.wav` | [Pouring grain or seeds by lucasfuchs](https://freesound.org/people/lucasfuchs/sounds/556974/) | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) |
| `assets/audio/music/morning_dew_loop.ogg` | [Morning Dew by Willosuna, Cozy Farm Music Pack demo](https://willosuna.itch.io/cozy-farm-music-pack) | [Bundled license](../assets/audio/music/LICENSE.txt) |

The Freesound records are matched using the download context and local audio
metadata. The remaining WAV and OGG demo tracks in `assets/audio/music/` are
covered by the same bundled license. The license permits use in personal and
commercial games without required attribution. It prohibits repackaging the
audio as a library or collection and registering it with Content ID or other
fingerprinting services.

## Asset Intake Checklist

1. Put runtime files in the matching asset category; do not overwrite or move an imported asset without checking all `res://` references.
2. Preserve the original license text or proof of license in `assets/licenses/<provider>/`.
3. Add the exact local file path, title, creator, source URL, license name, license URL, and required attribution to this inventory.
4. Add user-facing credit text to `CREDITS.md` when attribution is required or credit is intentionally provided.
5. Mark uncertain ownership or licensing as unverified and keep that asset out of release builds.

See `assets/licenses/README.md` for the license workflow and
`assets/licenses/ATTRIBUTION_TEMPLATE.md` for the record template.
