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
| npc_bryn.webp / npc_ondine.webp | Lighthouse keepers | Tower floors 1F and 2F |
| npc_crier.webp, npc_pell.webp (exists), npc_ola.webp | Saltmere townsfolk | Harbor crier, old netmender |
| npc_maelis.webp, npc_corwin.webp | Saltmere shrine / Mart keepers | |
| npc_fenwick.webp, npc_ysa.webp | Saltwind Coast trainers | Smuggler, fisher-girl |
| npc_soldier.webp | Crown soldiers | Thornwood Depths trainers |
| npc_cultist.webp | Hooded Stranger | Demon Captain's servant, Northern Hill Road |

## Overworld walk sheets (3 columns × 4 rows, like walk_elric)
walk_ember, walk_takumi, walk_nyle, walk_terran, walk_daiki (hero party leader on the docks), walk_corsa, walk_bryn, walk_ondine, walk_fenwick, walk_ysa
(Right now they fall back to the basic pixel figures.)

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
| Tide Crest icon | Crest list | Uses the Storm crest icon for now |

## Guild Room art
✅ DONE pr_gdoor (Guild Hall door), pr_gbanner (+ pr_gbanner_m cloth mask, tinted to the guild color), pr_gtrophy (Lv 4), pr_gwork (Lv 6 forge + brewing bench), pr_gpedestal (statues), pr_gchandelier (Lv 10)

## Hunting, fishing & cooking (stand-ins in use until the art exists)
- Animal battle sprites (also drawn small on the map), one image each, drop in and they're used automatically: an_hare, an_fowl, an_deer, an_boar, an_crab, an_elk, an_bear (.webp)
- art/hunt_icons.webp: 4x4 icon sheet in order: Raw Meat, Bone, Feather, Minnow, Speckled Trout, Mudcat, Marsh Eel, Glowfish, Moonfin, Silverfin, Red Snapper, Goldfin (last 4 cells empty). Then set HUNT_ART = true.
- art/meals.webp: 4x3 sheet in MEALS order (Grilled Skewer, Crispy Minnow Fry, Bone Broth, Hunter's Stew, Herb-Grilled Trout, Ember-Spiced Roast, Marsh Mudcat Gumbo, Frostmint Silverfin, Wayfarer's Pie, Lucky Eel Rolls, Glowfish Soup, Grand Hunt Feast). Then set MEAL_ART = true.
- Skill icons for Fishing and Cooking (emoji for now)
- Portraits npc_pike (Old Pike, fisherman, Hearthvale pond) and npc_marta (Cook Marta, Hearth Lounge)
