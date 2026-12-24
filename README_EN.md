# Alin's Adventure — Godot 4.8

> **Language / 语言**: [English](README_EN.md) | [简体中文](README.md)
>
> Current version: **1.0.2** (adds Android landscape touch controls and full touch support across all menus)

A ready-to-play 2D jump-and-stomp platformer with **16 levels**: Grassland → Temperate Forest → Frozen Snowfield → Volcano → Tropical Rainforest → Snow Mountain → Antarctica → Desert → Lake → Ocean → **Insect Kingdom** → **Candy Kingdom** → **Cloud Sky City** → **Dream Galaxy** → Outer Space → **Inside the Spaceship (Cyberpunk)**. Every level has its own background, regular enemies, final boss, BGM, and sound effects; clearing all 16 levels plays a **story epilogue**. On launch, an **intro animation** plays (starry portal → title reveal → 16-level silhouette montage → the little fox appears → departure; skippable), followed by the start screen where you can see your **all-time high score**, pick a **difficulty (Easy / Normal / Hard)**, and enter the **dedicated level-select screen** to choose your starting level.

## Bilingual Support (zh / en)
- **How to switch**: Press **L on any screen** to toggle Simplified Chinese / English instantly. The start screen also has a **"🌐 English（L）/ 🌐 中文（L）"** button in the top-right corner; the `(L)` is a shortcut hint.
- **English protagonist**: In English, the hero is named **Alin** and the title is **Alin's Adventure**; in Chinese, the hero is 小林酱 and the title is 小林酱大冒险.
- **Coverage**: 328 translation entries covering all 16 level names, hints, boss previews and names, scoreboard, life/retry/game-over panels, leaderboard, level transitions, intro animation, and the epilogue.
- **Live updates**: Pressing L mid-game refreshes the HUD, bottom level hint, banners, floating text, and any open panels immediately — no restart needed.
- **Persistence**: Your choice is saved to `user://settings.cfg` (`[i18n] lang="en"` or `"zh"`) and restored on the next launch.

## Start Screen & Difficulty
- **All-time high score**: Read from the local leaderboard `user://leaderboard.json`, shown in a gold banner below the title.
- **Difficulty**: Easy (default, family-friendly) / Normal / Hard — affects enemy speed, spawn interval, boss and mini-wolf HP, player lives, invincibility duration, coin-heal threshold, and shield/boss milestones.
- **Intro animation**: About 14 seconds on startup (starlight portal → title reveal → 16-level silhouette montage → the fox appears → departure). Press any key or tap to skip; it then enters the start screen automatically.
- **Dedicated level select**: The start screen keeps a single "Level Select" entry (showing the current level). It opens a 4×4 grid of all 16 levels; use `↑↓←→` to move the cursor, Space/Enter to confirm, Esc to go back, or click a card directly. Restarting with R returns to the selected starting level.
- **Difficulty parameters**: Easy (speed ×1.0 / Boss 3 HP / 3 lives / 1.8s invincibility), Normal (×1.18 / 4 HP / 3 lives / 1.3s), Hard (×1.4 / 5 HP / 2 lives / 0.9s).

## Android Touch Controls (new in v1.0.2)
- **Landscape locked**: `window/handheld/orientation=0` — rotate your phone to landscape to play.
- **Bottom-left ◀ / ▶**: Move left/right; slide your finger between the two buttons to switch directions.
- **Bottom-right large ↑ (Jump)**: Jump.
- **Top-right function keys**: ♪ mute/unmute SFX / 中·EN language toggle / ↻ retry current level / Ⅱ pause.
- **Menus and result panels**: Tap directly to operate (start, difficulty, level select, resume from pause, restart after results).
- **Build requirements**: JDK 17 + Android SDK Platform 36 + Build-Tools 36.1.0, with the SDK paths configured in Godot's editor settings. The debug-signed APK can be built with `--export-debug "Android"`.

## Run the macOS Build Directly
- `小林酱大冒险.app` on the Desktop is the compiled game — double-click to play without installing Godot.
- Ad-hoc signed with the quarantine attribute cleared; Universal binary (runs on both Apple Silicon and Intel).
- If macOS warns "cannot verify developer", right-click the app → Open.
- To rebuild: install the Godot 4.8 export templates, then run `Godot --headless --path . --export-release "macOS"` in the project directory. Presets are in `export_presets.cfg`.

## Run from the Godot Editor
Open Godot → Import `project.godot` → press F5.

## How to Play
- **Esc to pause**: Press **Esc** during gameplay to open the pause menu (Resume / Restart / Back to Start Screen); use ↑↓ to select, Space/Enter to confirm, or Esc again to resume. **L** still toggles language while paused.
- **Move**: ← → or A D (the character is clamped inside the screen and cannot run off-screen).
- **Jump**: ↑ / W / Space.
- **Scoring**: Jump onto a blue block from above to stomp it. Higher combos award more points (x10 → x20 → x30 …, up to a x5 multiplier).
- **Coins & healing**: Each gold coin is +5 points; collecting 3 coins restores 1 HP (max 3 HP). At full HP, 3 coins grant +30 bonus points instead.
- **Shield pickup**: Every 12 enemies spawned, a cyan shield appears. Pick it up for a glowing protective ring that absorbs one hit per layer (stackable; count shown at the top-right of the scoreboard).
- **Mini-wolf boss**: Every 25 enemies spawned, a mini-wolf boss appears — faster and more agile, with 2 HP (stomp twice), worth 40 base points.
- **🧲 Magnet pickup**: Every 8 enemies spawned, a red horseshoe magnet appears. Picking it up activates **6 seconds** of magnet pull — all coins on screen fly toward Alin, with a remaining-time bar on the scoreboard.
- **🔥 Frenzy mode**: Every multiple of **10 combo** triggers **8 seconds** of frenzy — stomp scores are **doubled (×2)** and a golden flame aura with sparks surrounds the fox. The remaining time is shown on the scoreboard; breaking the combo resets the buildup.
- **Level 1 (Grassland)**: The 1st and 2nd bosses are mini-wolves; the **3rd is the final boss "Wolf King"** — larger, wearing a gold crown, 3 HP (stomp 3 times). Defeating him opens the level-clear panel: **Space / Enter for Level 2**, R to replay from the start.
- **Level 2 (Temperate Forest)**: Snowy conifer forest; the 3rd mini-wolf becomes the **"Tiger King"** — orange-black stripes, crown, 3 HP.
- **Level 3 (Frozen Snowfield)**: Aurora night sky + ice-blue mountains + snowy pines + falling snow. **Regular enemies become "Ice Skaters"** — blue creatures in red scarves that glide with varying speed, bob slightly, and leave ice trails; 15 points per stomp (regular blue blocks are 10). The 3rd mini-wolf becomes **"Snow Leopard King"** — white fur, ice-blue eyes, ice-crystal crown, 3 HP.
- **Level 4 (Volcano)**: Dark red sky + volcanic cones + lava cracks + rising embers. **Regular enemies become "Lava Blobs"** — obsidian spheres with glowing lava cracks and fiery manes that bounce in volcanic arcs and splash sparks on landing; 15 points per stomp. The 3rd mini-wolf becomes **"Lava Tyrant"** — obsidian body, glowing cracks, horns, 3 HP.
- **Level 5 (Tropical Rainforest)**: Deep green jungle + vines + canopy + light shafts + butterflies; regular enemy **"Poison Dart Frog"** hops along in emerald green with orange spots; final boss **Anaconda** — coiled emerald giant snake with yellow markings, forked tongue, amber slit eyes, 3 HP.
- **Level 6 (Snow Mountain)**: Blue-white sky + three tiers of snowy peaks + pines + snowfall; regular enemy **"Snowball Beast"** rolls along the ground; final boss **Yeti** — shaggy white fur, ice-blue face, horns, red eyes, 3 HP.
- **Level 7 (Antarctica)**: Aurora + starry sky + icebergs + penguin silhouettes + ice field; regular enemy **"Sliding Penguin"** waddles and slides; final boss **Emperor Penguin King** — black-and-white penguin with gold crown and orange beak, 3 HP.
- **Level 8 (Desert)**: Warm orange gradient + blazing sun + dunes + cacti + dust; regular enemy **"Sand Scorpion"** scuttles sideways with raised stinger tail; final boss **Sandworm** — segmented tan body, gaping maw, sharp teeth, 3 HP.
- **Level 9 (Lake)**: Distant mountains + rippling water + lotus leaves and blossoms + reeds + dragonflies; regular enemy **"Jumping Fish"** leaps out of the water; final boss **Giant Catfish** — grey-brown giant fish with long whiskers, wide mouth, gold eyes, 3 HP.
- **Level 10 (Ocean)**: Deep blue gradient + surface light beams + coral + seaweed + rising bubbles; regular enemy **"Jellyfish"** drifts slowly with a pulsing bell; final boss **Giant Kraken** — purple-red body, multiple swaying tentacles, huge yellow eyes, 3 HP.
- **Level 11 (Insect Kingdom)**: Microscopic grass-blade perspective — warm yellow-green sky + giant flowers + dandelions + sunlight shafts + parallax giant grass leaves; regular enemy **"Seven-Spot Ladybug"** crawls and hops with a red shell and seven black spots, 15 points per stomp; final boss **"Beetle King"** — dark brown carapace, golden Y-shaped horn, compound eyes, 3 HP. Defeating it leads to Candy Kingdom.
- **Level 12 (Candy Kingdom)**: Pastel candy sky + cotton-candy clouds + lollipop trees + winding chocolate river + icing particles; regular enemy **"Gummy Bear"** bounces in translucent candy colors; final boss **"Cake Queen"** — three-tier cream cake with cherry crown and blush, 3 HP.
- **Level 13 (Cloud Sky City)**: Blue sky + rainbow bridge + floating islands and castle + hot-air balloons + fluffy sea of clouds; regular enemy **"Cloud Sprite"** — a blinking white cloud that drifts slowly; final boss **"Thunder Cloud King"** — dark grey thundercloud with flickering lightning eyes and gold crown, 3 HP.
- **Level 14 (Dream Galaxy)**: Purple-blue dream night sky + diagonal Milky Way + crescent-moon boat + floating dream islands + twinkling stardust + "Zzz"; regular enemy **"Star Sprite"** — a spinning floating five-pointed star; final boss **"Moon Guardian"** — crescent-moon face with orbiting star ring and forehead gem, 3 HP.
- **Level 15 (Outer Space)**: Starfield + nebula + ringed planet + meteors + space-station platforms; regular enemy **"Meteor"** spins and drifts with glowing cracks; final boss **"Alien Ship"** — silver saucer with blinking lights and a green alien inside the glass dome, 3 HP.
- **Level 16 (Inside the Spaceship · Cyberpunk)**: Deep purple neon cabin + neon city skyline outside the viewport + holographic projection planet + circuit-neon pillars + falling data streams + neon grid floor; regular enemy **"Patrol Drone"** hovers with a blinking red scanner eye and neon rotors; final boss **AI Core "Cyber Eye"** — octagonal mechanical shell, three rotating neon rings, central red single eye, electronic antennae, 3 HP. Defeating it shows "🏆 All Levels Cleared!", then Space/Enter plays the **story epilogue**.
- **Epilogue**: After clearing Level 16, the run's score is recorded to the leaderboard and a multi-scene animation plays — core shatters → alien friend appears → journey through the stars → results → "THE END". Any scene can be skipped; press any key at the end to return to the start screen.
- **Distinct enemies**: Grassland/Forest keep the blue blocks; Snowfield/Volcano use Ice Skaters/Lava Blobs; Levels 5–16 each have their own regular enemy switched via the level config `mob_scene`, with distinct behaviors (gliding / bouncing / rolling / scuttling / floating, etc.) and palettes. All follow the same rules — one stomp defeats them, contact costs HP — keeping the family-friendly difficulty.
- **Progress carried between levels**: Cumulative score, HP, and shields are preserved; per-level spawn counters and boss progress reset.
- **Background music**: 16 dedicated BGM tracks (one per level) plus intro and epilogue themes, cross-faded on level changes and looped by a global BGM autoload.
- **Taking damage**: Hitting a block's side or underside costs 1 HP (shields are consumed first), followed by 1.8s of invincibility blinking.
- **Three chances per level**: Each level gives 3 chances, shown as "Chances ●●●" in the top-left HUD. When HP runs out but chances remain, a **retry panel** appears — **Space / Enter retries the current level** (score rolls back to the value on entering the level to prevent farming), **R restarts from the beginning**. Only after all 3 chances are used does the game truly end, showing the results panel and top-5 leaderboard; press any key to restart from Level 1. Chances reset to 3 when advancing to the next level.
- **Level transition animation**: After clearing a level and pressing Space/Enter, a ~2.6s transition plays (current level fades out → arrow + next-level emoji pops in → banner with the new level name and theme color + boss preview → white sweep fade-in). Colors follow the next level's theme; press any key to skip.
- **Leaderboard**: The top 5 local scores are recorded automatically (sorted by score descending, tied by highest combo) in `user://leaderboard.json`. If you make the board, that row gets a gold border, flashing text, a ★ marker, and a celebratory sound.

## Opening the Project
1. Open `/Applications/Godot.app` (or search "Godot" in Spotlight).
2. In the Project Manager, click **Import**, then select `project.godot` in this folder.
3. Click **Import & Edit**, then press F5 to run the main scene.

Command line (optional):
```bash
"$HOME/.local/bin/godot" --path .          # open the project
"$HOME/.local/bin/godot" --path . -e        # open the editor
```

## Visual Features
- **Intro animation**: Rotating starlight portal descends → "小林酱大冒险 / Alin's Adventure" title appears → silhouette montage across 16 levels (emoji + level name + progress dots) → the little fox with a pink bow appears → "Ready". Skippable at any time.
- **Protagonist**: Code-drawn little fox with directional flipping, running leg swing, jump stretch, landing squash, and blinking; a golden flame aura and sparks appear in frenzy mode.
- **Start screen**: Gradient sky + drifting clouds + green grass + bouncing, blinking fox with a pink bow; title, high-score banner, three difficulty buttons, a single "Level Select" entry (showing the current level), and a "Start Game" button.
- **Dedicated level select**: Deep blue-purple starry background with a 4×4 grid of level cards (emoji + level number + name); current level highlighted in green, cursor in blue; keyboard and mouse both supported.
- **Background (Grassland, daytime)**: Gradient blue sky, rays from a rotating sun, drifting clouds, two layers of green hills, wooden fences, swaying grass, colorful wildflowers, and butterflies — all with parallax scrolling.
- **Background (Temperate Forest)**: Cool-toned sky, crescent moon, misty conifers (two layers of snowy pines), falling snow, white snowy ground.
- **Background (Frozen Snowfield)**: Aurora ribbons, starry sky, two layers of ice-blue snow-capped mountains, snow-covered pines, falling snow, ice reflections.
- **Background (Volcano)**: Dark red gradient sky, drifting ash clouds, erupting volcanic cones and lava flows, ground lava cracks, rising sparks.
- **Background (Levels 5–11)**: Tropical rainforest (vines / canopy / light shafts / butterflies), Snow Mountain (three tiers of peaks / pines / snowfall), Antarctica (aurora / icebergs / penguin silhouettes), Desert (blazing sun / dunes / cacti / dust), Lake (distant mountains / ripples / lotus leaves / dragonflies), Ocean (light beams / coral / seaweed / bubbles), Insect Kingdom (microscopic grass / giant flowers / dandelions / sunlight shafts / tiny flying bugs).
- **Background (Level 12 · Candy Kingdom)**: Pastel sky, cotton-candy clouds, spiral lollipop trees, winding chocolate river, icing particles, frosted ground.
- **Background (Level 13 · Cloud Sky City)**: Blue sky, rainbow bridge, hot-air balloons, floating islands and castle, fluffy sea of clouds and cloud ground.
- **Background (Level 14 · Dream Galaxy)**: Purple-blue night sky, diagonal Milky Way, crescent-moon boat, floating dream islands, "Zzz" lettering, twinkling stardust, nebula ground.
- **Background (Level 15 · Outer Space)**: Starfield, nebula, ringed planet, meteors, space-station platforms.
- **Background (Level 16 · Inside the Spaceship)**: Deep purple neon cabin, ceiling neon light strips, scrolling neon city skyline and billboards outside the window, rotating holographic planet on the right, circuit-neon wall pillars, falling data-stream columns, neon grid floor — cyberpunk and continuously scrolling.
- **Side-scrolling parallax**: Every level's background scrolls left automatically (46 px/s base), creating the sense that the hero is running forward while the world moves back. Mountains, forests, dunes, icebergs, and ground textures use different parallax factors (distant slower, near faster), with additional parallax from player movement. Repeating elements use world-index modulo for seamless looping — no gaps or jumps no matter how long you play; distant single objects (sun / moon / planet) keep a slight parallax.
- Ground and hint text colors switch together on level change.
- **Scoreboard**: Gold-bordered panel at the top — score on the left (rolling digits + bounce highlight), coin progress in the middle (3 coin icons that light up and heal), combo badge, heart-based HP on the right, and shield count at the far right. Below the panel are remaining-time bars for 🔥 Frenzy and 🧲 Magnet.
- **Shield aura**: A cyan glowing ring with orbiting light points surrounds the fox; more layers make the ring brighter.

## Sound Effects
- Jump: light rising tone
- Stomp: short burst, pitched higher with combo
- Damage: low descending tone
- Game over: descending scale
- Coin: crisp two-note "ding-dong"
- Heal: warm rising scale
- Leaderboard entry: fast ascending celebratory arpeggio
- Shield pickup: bright magical two-tone; shield break: high-frequency burst
- Mini-wolf entrance: low threatening slide
- Tiger entrance: deep roar + descending slide
- Snow leopard entrance: low growl; Lava Tyrant entrance: fiery rumble
- Ice Skater glide: rising "whoosh" at speed peaks (cooldown prevents spam); Lava Blob landing: low-frequency "thud" impact
- Levels 5–11 boss entrances: anaconda hiss, yeti growl, emperor penguin call, sandworm rumble, giant catfish low moan, kraken deep-sea boom, Beetle King deep roar
- Levels 5–11 regular enemies: frog croak, snowball rolling, penguin chirp, scorpion claw clack, fish splash, jellyfish drift, ladybug wing buzz (low-volume entrance cues)
- Magnet pickup: upward magnetic sweep; frenzy trigger: bright explosive chord
- Levels 12–14 bosses/mobs: Cake Queen sweet rumble, Gummy Bear bouncy pop, Thunder Cloud King rolling thunder, Cloud Sprite soft whoosh, Moon Guardian ethereal long tone, Star Sprite crisp chime
- Levels 15–16: meteor fall, patrol drone electronic hum, AI Core low rumble + electronic screech, epilogue crisp bell
- Level clear: cheerful ascending victory arpeggio
- Background music: 16 looping BGM tracks (one per level) + intro BGM + epilogue BGM, cross-faded on level changes
- Sound assets live in `sounds/` (WAV), managed by `scripts/audio_manager.gd` and played by the `AudioManager` node in the main scene; BGM is looped and cross-faded by the global `BgmManager` autoload.

## File Structure
- `scenes/intro.tscn`: Intro animation (5 acts, skippable, transitions to the start screen; current startup scene)
- `scenes/start_screen.tscn`: Start screen (title + fox + difficulty + level-select entry + start button)
- `scenes/level_select.tscn`: Dedicated level select (16 levels in a 4×4 grid, keyboard/mouse)
- `scenes/ending.tscn`: Epilogue animation (multi-scene story + results)
- `scenes/main.tscn`: Main scene (ground, player, enemy/coin/shield containers, timers, HUD, result panels, audio manager)
- `scenes/enemy.tscn`: Blue block enemy (Area2D, Grassland/Forest)
- `scenes/ice_skater.tscn`: Ice Skater enemy (Area2D, Snowfield, ice gliding)
- `scenes/lava_blob.tscn`: Lava Blob enemy (Area2D, Volcano, volcanic bouncing)
- `scenes/coin.tscn`: Coin (Area2D, 3D flip and shine, flies to player when magnet is active)
- `scenes/shield.tscn`: Shield pickup (Area2D, cyan glowing shield)
- `scenes/magnet.tscn`: Magnet pickup (Area2D, red horseshoe magnet, attracts coins for 6s)
- `scenes/wolf.tscn`: Mini-wolf boss (Area2D, 2 HP, agile jumping)
- `scenes/alpha_wolf.tscn`: Wolf King boss (Area2D, 3 HP, crown, Grassland finale)
- `scenes/tiger.tscn`: Tiger King boss (Area2D, 3 HP, crown, Forest finale)
- `scenes/snow_leopard.tscn`: Snow Leopard King boss (Area2D, 3 HP, ice crown, Snowfield finale)
- `scenes/lava_tyrant.tscn`: Lava Tyrant boss (Area2D, 3 HP, lava cracks, Volcano finale)
- `scenes/anaconda.tscn` / `yeti.tscn` / `emperor.tscn` / `sandworm.tscn` / `catfish.tscn` / `kraken.tscn` / `alien.tscn`: 7 final bosses for Levels 5–11 (all extend `creature_boss.gd`)
- `scenes/mob_frog.tscn` / `mob_snowball.tscn` / `mob_penguin.tscn` / `mob_scorpion.tscn` / `mob_fish.tscn` / `mob_jelly.tscn` / `mob_meteor.tscn`: 7 dedicated regular enemies for Levels 5–11 (all extend `creature_mob.gd`)
- `scenes/beetle_king.tscn`: Level 11 final boss "Beetle King" (extends `creature_boss.gd`)
- `scenes/mob_ladybug.tscn`: Level 11 regular enemy "Seven-Spot Ladybug" (extends `creature_mob.gd`)
- `scenes/cake_queen.tscn` / `thunder_king.tscn` / `moon_guardian.tscn`: Levels 12–14 final bosses (Cake Queen / Thunder Cloud King / Moon Guardian, extend `creature_boss.gd`)
- `scenes/mob_gummy.tscn` / `mob_cloud.tscn` / `mob_star.tscn`: Levels 12–14 regular enemies (Gummy Bear / Cloud Sprite / Star Sprite, extend `creature_mob.gd`)
- `scenes/ai_core.tscn`: Level 16 final boss "Cyber Eye" (extends `creature_boss.gd`)
- `scenes/mob_drone.tscn`: Level 16 regular enemy "Patrol Drone" (extends `creature_mob.gd`)
- `scripts/game_config.gd`: Global config (autoload) — difficulty selection and parameters, 16 level names, starting level, cross-scene state
- `scripts/player.gd`: Player control, stomp bounce, damage/invincibility (duration by difficulty), `heal()`, `add_shield()`, screen-boundary clamping, frenzy timer
- `scripts/enemy.gd`: Blue block enemy movement and stomp/collision detection
- `scripts/ice_skater.gd`: Ice Skater drawing (red scarf, ice trails, snowflakes), variable-speed ice gliding and ground bobbing, 15-point stomp
- `scripts/lava_blob.gd`: Lava Blob drawing (obsidian sphere, lava cracks, flames, landing sparks), parabolic eruption bounce, 15-point stomp
- `scripts/coin.gd`: Coin bobbing, flip drawing, collection, magnet attraction
- `scripts/shield.gd`: Shield pickup bobbing, drawing, collection
- `scripts/magnet.gd`: Magnet pickup bobbing, drawing, collection
- `scripts/wolf.gd`: Mini-wolf agile movement, 2-HP stomp detection, damage flash
- `scripts/alpha_wolf.gd`: Wolf King drawing (crown, mane, HP dots), 3-HP stomp detection, `defeated` clear signal
- `scripts/tiger.gd`: Tiger King drawing (stripes, crown, forehead mark), 3-HP stomp detection, `defeated` signal
- `scripts/snow_leopard.gd`: Snow Leopard King drawing (white fur, rosettes, ice crown), 3-HP stomp detection, `defeated` signal
- `scripts/lava_tyrant.gd`: Lava Tyrant drawing (obsidian body, lava cracks, flame mane), 3-HP stomp detection, `defeated` signal
- `scripts/creature_boss.gd`: Shared boss base class (movement / bobbing / 3 HP / stomp / damage flash / `defeated`); the newer bosses extend it and only implement drawing
- `scripts/anaconda.gd` / `yeti.gd` / `emperor.gd` / `sandworm.gd` / `catfish.gd` / `kraken.gd` / `alien.gd`: Levels 5–11 boss drawings
- `scripts/creature_mob.gd`: Shared regular enemy base class (movement / stomp / collision / entrance SFX); the newer enemies extend it with their own drawing and behavior
- `scripts/mob_frog.gd` / `mob_snowball.gd` / `mob_penguin.gd` / `mob_scorpion.gd` / `mob_fish.gd` / `mob_jelly.gd` / `mob_meteor.gd`: Levels 5–11 regular enemy drawings and behaviors (bounce / roll / slide / scuttle / jump / float / spin)
- `scripts/beetle_king.gd` / `mob_ladybug.gd`: Level 11 boss and regular enemy drawing and behavior
- `scripts/cake_queen.gd` / `thunder_king.gd` / `moon_guardian.gd`, `mob_gummy.gd` / `mob_cloud.gd` / `mob_star.gd`: Levels 12–14 boss and regular enemy drawing and behavior
- `scripts/ai_core.gd` / `mob_drone.gd`: Level 16 boss and regular enemy drawing and behavior
- `scripts/intro.gd`: Intro animation (5 acts: portal / title / 16-level montage / fox entrance / departure; skippable, plays intro BGM, enters start screen)
- `scripts/start_screen.gd`: Start screen drawing (high score / difficulty / level-select entry / start button), keyboard navigation + mouse/touch click, writes GameConfig before starting
- `scripts/level_select.gd`: Dedicated level select (16-level grid cursor/click, writes `GameConfig.start_level`)
- `scripts/ending.gd`: Epilogue animation (5 scenes: core shatters / alien friend / star journey / results / THE END; skippable, returns to start screen)
- `scripts/game_manager.gd`: Random enemy/coin spawning, per-level dedicated mobs (14 of 16 levels have them), difficulty parameter application, starting from the selected level, shield/magnet/mini-wolf milestones, 16-level data-driven flow, 3rd-boss finale, background/BGM switching, scoring and combos, coin healing, magnet pull / frenzy x2, 3 chances per level (retry / game over), epilogue trigger, HUD, restart
- `scripts/player_visual.gd`: Fox protagonist drawing and animation (including the golden frenzy flame aura)
- `scripts/background.gd`: 16-theme seamlessly scrolling parallax backgrounds, `set_theme()` switching, `_layer()` parallax offsets, `_wrap()` infinite looping
- `scripts/bgm_manager.gd`: BGM looping and cross-fade (global autoload)
- `scripts/scoreboard.gd`: Top scoreboard drawing and animations
- `scripts/leaderboard.gd`: Top-5 leaderboard data I/O and sorting (`user://leaderboard.json`)
- `scripts/leaderboard_panel.gd`: Results panel leaderboard drawing and entry-row flashing
- `scripts/audio_manager.gd`: Sound effect playback
- `scripts/i18n.gd`: Bilingual dictionary (328 entries), runtime language switching, L shortcut, persistence (`user://settings.cfg`)
- `scripts/touch_controls.gd` / `scripts/touch_pad.gd`: Android landscape multi-touch virtual gamepad
- `scripts/pause_panel.gd`: Esc pause menu (bilingual, keyboard/touch)
- `sounds/`: 43 SFX + 18 BGM tracks (including intro and epilogue; 61 WAV files total)
- `project.godot`: Project configuration (startup scene `intro.tscn`; autoloads: `BgmManager`, `GameConfig`, `I18n`, `TouchControls`)
- `icon.svg`: Little fox icon with a pink bow

## Restart Behavior
Pressing R / Enter / Space after game over performs an **explicit state reset** (clears enemies, restores HP, zeroes the score, restarts spawning) without relying on scene reload, ensuring every run scores properly.

## Difficulty Curve
Three difficulty levels are available on the start screen, defaulting to **Easy** (family-friendly):

| Parameter | Easy | Normal | Hard |
|---|---|---|---|
| Enemy speed multiplier | ×1.0 | ×1.18 | ×1.4 |
| Spawn interval | 1.9→1.2s | 1.6→0.95s | 1.3→0.75s |
| Boss HP | 3 | 4 | 5 |
| Mini-wolf HP | 2 | 2 | 3 |
| Player lives | 3 | 3 | 2 |
| Invincibility after hit | 1.8s | 1.3s | 0.9s |
| Coins needed to heal | 3 | 4 | 5 |
| Shield milestone | every 12 enemies | every 15 enemies | every 18 enemies |

Easy (family-friendly) details:
- Spawn interval starts at 1.9s with a **1.2s floor** (previously 1.4→0.8s), so enemies appear less frequently
- Regular enemy speed **105–145** (capped at 170, previously 240), mini-wolf **140–175** (capped at 210, previously 300), bosses **125–134** (previously 165–178) — catchable and dodgeable
- Ice Skater speed variation narrowed to 0.68–1.12×; Lava Blob bounce amplitude reduced to 38–54 for more forgiving stomp timing
- Airborne spawns reduced to **15%** (previously 25%) for easier stomps
- Post-hit invincibility extended to **1.8s** (previously 1.2s)
- Shield reward every **12 enemies** spawned (previously 20)
- Wolf-type boss every 25 enemies — the 1st and 2nd are mini-wolves (2 HP), the 3rd upgrades to the level's final boss (**3 HP**, previously 5); bosses **no longer speed up when stomped**, and defeating one clears the level
- A coin spawns randomly every 3.5–6s, offset from the enemy rhythm

## Possible Future Additions
1. More power-ups (speed boost, stronger shields)
2. More enemy types (chasing, splitting)
3. Particle effects (stomp burst, coin pickup, shield shatter)
4. Officially signed Android store build and launcher icon
5. Gamepad / joystick support

## Learning Resources
- Official docs: https://docs.godotengine.org/en/4.x/
- Official step-by-step tutorial: https://docs.godotengine.org/en/4.x/getting_started/step_by_step/your_first_game.html
- GDScript reference: https://docs.godotengine.org/en/4.x/getting_started/scripting/gdscript/gdscript_basics.html
