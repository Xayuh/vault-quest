# A New World — art needed for the new story chapters

Everything below is already wired into the game. Until the art exists, the game uses a stand-in (another sprite, no portrait, or a painted color backdrop). Drop the file into `new-world/art/` with the exact name and it appears automatically, except where noted.

## Story portraits (dialogue, same style as npc_terran / npc_sune)
| File | Who | Notes |
|---|---|---|
| npc_ember.webp | ✅ DONE Ember Von Ashford | Fiery red high ponytail, bright blue eyes, Royal Guard trainee armor, magic sword |
| npc_takumi.webp | ✅ DONE Takumi Ishida | Classmate. Messy hair over his eyes, ink-stained hands, sketchbook. Hollowborn now: faint sea-serpent scales on his neck |
| npc_nyle.webp | ✅ DONE Nyle | Country-born brute, curly blond hair, green eyes, built like a wall, farmer's axe |
| npc_aria.webp | ✅ DONE Princess Aria (elf) | Blue hair in twin buns, pointed ears, grey eyes, gentle smile, royal gown |
| master_corsa.webp | ✅ DONE Harbormaster Corsa | Tower master of Tidewatch Lighthouse (Tidal). Sea captain's coat, weathered, keeps the light |
| npc_bryn.webp / npc_ondine.webp | ✅ DONE Lighthouse keepers | Tower floors 1F and 2F |
| npc_crier.webp, npc_pell.webp (exists), npc_ola.webp | ✅ DONE Saltmere townsfolk | Harbor crier, old netmender |
| npc_maelis.webp, npc_corwin.webp | ✅ DONE Saltmere shrine / Mart keepers | |
| npc_fenwick.webp, npc_ysa.webp | ✅ DONE Saltwind Coast trainers | Smuggler, fisher-girl |
| npc_soldier.webp | ✅ DONE Crown soldiers | Thornwood Depths trainers |
| npc_cultist.webp | ✅ DONE Hooded Stranger | Demon Captain's servant, Northern Hill Road |

## Overworld walk sheets (3 columns × 4 rows, like walk_elric)
✅ DONE walk_ember, walk_nyle, walk_corsa, walk_pike, walk_marta (takumi, terran, daiki already had sheets)
✅ DONE walk_bryn, walk_ondine, walk_fenwick, walk_ysa

## Monsters / bosses (battle sprites)
| Species | Now using | Needs |
|---|---|---|
| ✅ DONE Brinecoil, the Grotto Serpent (Tidal boss, Drowned Grotto B2) | Leviathan's sprite | Its own barnacle-crusted sea serpent |
| ✅ DONE Vorgath, Demon Captain (Shadow boss, Brookhollow) | Malgrith's sprite | A horned demon captain who can speak (the first speaking demon) |
| ✅ DONE Hornfiend (Shadow, Northern Hill Road) | Warchief's sprite | Horned humanoid demon, the kind that besieged Brookhollow |
| ✅ DONE The dying dragon (Dragon Sanctuary, map figure) | Pyrasaur's sprite | A huge ember-scaled dragon lying broken in the ruins (overworld, big) |

## Places
| File | What | Notes |
|---|---|---|
| ✅ DONE sc_vault.webp | Royal vault scene backdrop | Golden egg on a pedestal under the elven palace. After adding it, put 'vault' in SCENE_ART |
| ✅ DONE tw_tide.webp | Tidewatch Lighthouse building | Then add `tide1:'tw_tide'` to BLD_TO |
| ✅ DONE cave_grotto.webp | Drowned Grotto entrance | Then add `grotto1:'cave_grotto'` to BLD_TO |
| ✅ DONE bgx_saltmere.webp | Coast / harbor battle backdrop | Saltmere and Saltwind Coast use the Mistfen backdrop for now |
| ✅ DONE bgx_thornwood.webp | Deep ancient forest backdrop | Thornwood and the Sanctuary use the Gloomroot backdrop for now |
| ✅ DONE bgx_brookhollow.webp | Burned farming village / hills | Uses the Whisperwood backdrop for now |
| ✅ DONE crest_tide.webp | Tide Crest icon | |

## Guild Room art
✅ DONE pr_gdoor (Guild Hall door), pr_gbanner (+ pr_gbanner_m cloth mask, tinted to the guild color), pr_gtrophy (Lv 4), pr_gwork (Lv 6 forge + brewing bench), pr_gpedestal (statues), pr_gchandelier (Lv 10)

## Hunting, fishing & cooking (stand-ins in use until the art exists)
- ✅ DONE Animal battle sprites: an_hare, an_fowl, an_deer, an_boar, an_crab, an_elk, an_bear
- ✅ DONE art/hunt_icons.webp (4x3)
- ✅ DONE art/meals.webp
- ✅ DONE Skill icons sk_fishing, sk_cooking
- ✅ DONE Portraits npc_pike, npc_marta

## Act II, Part 1: The Silver Road (stand-ins in use until the art exists)
| File | What | Now using |
|---|---|---|
| ✅ npc_haruto.webp + walk_haruto.webp | Haruto, your classmate: Gilded Hunt beast-handler with light-chains, school uniform under a hunter's coat | No portrait, basic pixel figure |
| ✅ npc_hunter.webp + walk_hunter.webp | Gilded Hunt hunter (gold-and-brown coat, gold-fletched arrows) for the Silver Road trainers | Basic pixel figure |
| ✅ mon_stonehide.webp | The stonehide: rhino-sized grazer, gray slate-tile plates, bony brow-shield, one short blunt horn (battle sprite, also used on the map) | Gargant's sprite |
| ✅ npc_halvard.webp + mon_halvard.webp | Halvard of the Named (dialogue portrait + battle sprite): 2.6 m, ram horns, charcoal hide, cracked bone mask with one ember-gold eye, ragged dark leather coat | Vorgath's sprite |
| ✅ mon_whitewolf.webp | The White Wolf (your Wolf Form): horse-sized white wolf, dark black-violet flame along its mane, facing right | Lunarfang, whitened |
| ✅ npc_valerian.webp | Prince Valerian (Moonspire cutaway) | No portrait |
| ✅ npc_yusuke.webp | Yusuke Endo, classmate in round glasses who takes notes | No portrait |
| ✅ bgx_silverroad.webp / bgx_bramble.webp | Silver Road and Bramble Deeps battle backdrops | Brookhollow / Thornwood backdrops |

## Act II, Part 2: Sylvaris (stand-ins in use until the art exists)
| File | What | Now using |
|---|---|---|
| ✅ npc_nell.webp + walk_nell.webp | Nell Quickfoot: about 16, small and wiry, freckled, choppy sandy-brown hair, tall hare ears with dark tips, amber eyes, patched dark-green lantern-bearer's cloak, wrapped bare feet, shuttered tin lantern on a hooked pole | No portrait, basic pixel figure |
| ✅ npc_aldous.webp + walk_aldous.webp | Master Aldous Wren: human scholar about 50, thin and stooped, long thinning gray hair tied with a black ribbon, deep-green robes with ink-stained cuffs, gold open-book pin with an amber stone, glossy black-glass burn scar on his left hand, no glasses (NOT the Duskmoor sage) | No portrait, borrowed walk |
| ✅ npc_kaito.webp + walk_kaito.webp | Kaito: athletic bard, messy black hair with bold crimson streaks, copper-amber eyes, always grinning, crimson-and-gold title-cloak, small elven lute on his back | No portrait |
| ✅ npc_mei.webp + walk_mei.webp | Mei Kanzaki: purple-black hair in a big high bun with a RED clip, blunt bangs, dusky rose eyes, charcoal-violet title-cloak, dark gloves, short flat black shadow-blade | No portrait |
| ✅ walk_aria.webp | Princess Aria walk sheet (portrait exists) | Basic pixel figure |
| ✅ npc_hatchling.webp + walk_t_hatchling.webp | The dragon hatchling: black and gold (black scales edged in gold, gold belly and horns), cat-sized, molten-gold eyes (portrait + small sprite) | Embrik's sprite |
| ✅ bgx_sylvaris.webp | Sylvaris terraces battle backdrop (white city, lanterns, two moons) | Silver Road backdrop |
| ✅ bgx_weir.webp | The Weir undercity backdrop (cisterns, lanterns, falls) | Crypt backdrop |
| ✅ bgx_moonhall.webp | Hall of Two Moons (Ren fight) | Vault room backdrop |
| ✅ sc_sylvaris / sc_festival / sc_vaultgold / sc_dawnhills / sc_moonspire | Cutscene backdrops: the white city reveal, festival night, the hatching, dawn in the western hills | Color gradients |

## The dragon line (your hatchling's evolutions)
| File | What | Now using |
|---|---|---|
| ✅ mon_gildwyrm.webp + mon_gildwyrm_back.webp + walk_t_gildwyrm.webp | Dragon (stage 2, Lv 60 + Shadow Runestone): young black-and-gold drake, front + back battle sprites and walk sheet | Hatchling art |
| ✅ mon_aurumnox.webp + mon_aurumnox_back.webp + walk_t_aurumnox.webp | Elder Dragon (stage 3, Lv 75 + Shadow Runestone): grown black-and-gold dragon like its mother | Hatchling art |
| ✅ mon_hatchling_back.webp | Hatchling back view | |

## Act II tilesets, props and buildings (drop-in: the game switches over as each file arrives)
| File | What |
|---|---|
| ✅ tiles_silver.webp · ✅ tiles_silver_road.webp · ✅ decor_silver.webp | Silver Road: ground sheet, silver flagstone road autotile, roadside props |
| ✅ tiles_ashen.webp | Brookhollow (burned): ash ground sheet |
| ✅ tiles_sylvaris.webp · ✅ tiles_sylvaris_road.webp · ✅ tiles_sylvaris_shore.webp · ✅ decor_sylvaris.webp | Sylvaris: garden ground, marble avenue autotile, canal autotile, city props |
| ✅ tiles_weir.webp · ✅ tiles_weir_road.webp · ✅ tiles_weir_shore.webp · ✅ decor_weir.webp | The Weir: wet stone ground, plank walkway autotile, channel autotile, undercity props |
| ✅ tiles_bramble_dun.webp · ✅ tiles_cistern_dun.webp | Dungeon sheets: Bramble Deeps, Old Cistern |
| ✅ tiles_sylvaris_int.webp · ✅ props sheet (pr_sy_0..11) | Sylvaris interiors (study, vault, Hall of Two Moons) |
| ✅ bld_sy_gate · ✅ bld_sy_athenaeum · ✅ bld_sy_moonspire · ✅ bld_sy_house · ✅ bld_sy_house2 | Sylvaris buildings |
| ✅ bld_wr_shrine · ✅ bld_wr_market · ✅ bld_wr_cistern · ✅ bld_wr_lift | Weir buildings |
| ✅ bld_bh_ruin · ✅ bld_bh_ruin2 · ✅ bld_bh_chapel | Brookhollow ruins and chapel |

## QoL update (from the Dec 7 note sheet)
| File | What |
|---|---|
| ✅ logo_newworld.webp · icon_app.png | New title logo (transparent) and square app icon matching the dark crimson-and-gold game style |
| ✅ worldmap2.webp | Unlabeled world map including Act II places (Silver Road, Sylvaris, the Weir falls, Bramble Deeps); names are drawn by the game |
| ✅ icons_buildings.webp | 4x3 town-map icon sheet: shrine, shop, guild, blacksmith, alchemist, jeweler, decor, home, tower, dungeon, inn/tavern, exit |
| ✅ icons_menu.webp | Journal, Party, Settings menu icons |
| ✅ fx_w_<weapon>.webp ×11 (all done) · ✅ fx_r_<rune>.webp ×10 · ✅ fx_lw_<rune>.webp ×10 | Attack effects without characters: one swing/strike per weapon, one burst per rune element, combined in code for all 110 rune×weapon pairs |

## Act III, Chapter 6 (The Law Changes Hands)
- Portraits: Commander Ronald, Natsuki (Swordmaster), Ithiel the Royal Steward, King Valerian crowned (optional variant)
- Walk sheets: Kiyoha, Riku (both now stand in Oldroot)
- Scenes (optional; gradients used for now): the ash of Oldroot at dusk, the Hall of Two Moons coronation, the Weir grate under Greyhold

## Act IV (The Hollow)
- Portraits: Emi (alchemist), Mio (Oracle), Mother Grieve (nine-tailed fox demon, ember-red foxfire), Ithiel the Royal Steward, Commander Ronald, Rina, Yuna, Natsuki, The First (faded black gakuran, tarnished gold buttons), Queen Aria (crowned), Valerian as Hollowborn (velvet antler nubs, moss-green ring eyes)
- Scenes (gradients used for now): Luna's mist meadow, the Gray Chronicle (sepia), the circle in Luna's dark room, the Weeping Stones, the lakeshore camp, the islands falling, the Root Gate chamber, the Hollow, the Hall of Two Moons coronation, the Sunless March throne hall
- Tiles (optional): Gloaming Hills and the lakeshore reuse existing regions

## Mythical Tamables (line sheets 3x2: fronts top, backs bottom; then walk sheets per form)
- Unicorn line: Starfoal, Glimmane, Aurelhorn (Celestial)
- Kelpie line: Ripplefoal, Tidecharger, Abyssteed (Tidal)
- Kirin line: Cragfawn, Jadestride, Peakwarden (Earth)
- Griffin line: Plumecub, Talonhart, Aerithane (Storm)
- Cerberus line: Duskpup, Gravejaw, Threnhowl (Shadow)
- Winged lion line: Cindercub, Blazewing, Volcanthar (Ember)
Until art arrives they borrow their element family's sprites.

## Dungeon & tower overhaul (optional art)
- Hollowspire watchers (currently plain sprites): Watcher Seren, Watcher Merrick, High Watcher Isolde — portrait + walk sheet each.
- Ossuary King and The Ashen Hunger bosses use existing monster sprites; a dedicated boss walk sheet would make them stand out.

## Dungeon & tower art pack (Dec 14) — refs in /tmp/refs12
| File | What |
|---|---|
| ✅ tiles_gloom_dun · ✅ tiles_crypt_dun · ✅ tiles_grotto_dun · ✅ tiles_ossuary_dun · ✅ tiles_hollow_dun · ✅ tiles_bramble_dun (redone) | Dungeon sheets (4x4, dungeon layout) |
| ✅ tiles_spire_dun · ✅ tiles_storm_dun · ✅ tiles_tide_dun · ✅ tiles_hspire_dun | Tower sheets (4x4, tower layout; cell 12 = carpet runner) |
| ✅ objs_dungeon | 4x4 object sheet: gate, levers, key, campfire, cracked wall, runes, 3 doors, speaking stone, ward, pack, plate, dark stair |
| ✅ walk_ossking · ✅ walk_ashen · ✅ mon_ossking · ✅ mon_ashen | Boss walk sheets + battle sprites |
| ✅ npc_seren · ✅ npc_merrick · ✅ npc_isolde · ✅ walk_seren · ✅ walk_merrick · ✅ walk_isolde | Hollowspire watchers |
| ✅ bgx_grotto · ✅ bgx_tide · ✅ bgx_ossuary · ✅ bgx_hollowedge · ✅ bgx_hollowspire | Battle backgrounds |

## Act V: The Second Summoning (Dec 18) — refs in /tmp/refs13
| File | What |
|---|---|
| ✅ npc_hina · ✅ walk_hina | Hina Aoyagi (16), party member |
| ✅ npc_souta | Souta Mikami, Hero of Iron |
| ✅ npc_osric | King Osric of Kaldmark |
| ✅ npc_brisa | Brisa (Sylvaris, mouse ears) |
| ✅ all eight Act V scenes | Act V scene art |
| ✅ npc_yuna | Yuna (Ren's companion, no core) |

## Act VI: The Fallen One (Dec 18)
| File | What |
|---|---|
| ✅ all eight Act VI scenes | Act VI scene art |
| ✅ mon_ashleviathan | Ash Leviathan battle sprite (final boss phase 2) |
| walk_souta · walk_osric | Post-truce map sprites |

## Walkable Act V–VI places (Dec 18) — refs in /tmp/refs18
| File | What |
|---|---|
| tiles_kaldmark · tiles_kaldmark_road · decor_kaldmark | Hollin Crag city tiles (gray stone, snow), same layouts as the Weir sheets |
| bld_hc_ironhall · bld_hc_guesttower · bld_hc_anvil · bld_hc_healer · bld_hc_mart | Hollin Crag buildings |
| bld_tent_elv · bld_tent_kal | Ashline camp tents |
