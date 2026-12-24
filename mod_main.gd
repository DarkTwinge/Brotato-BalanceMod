extends Node

const BALMOD_DIR = "res://mods-unpacked/DarkTwinge-BalanceMod/"
const BALMOD_DIR_E = "res://mods-unpacked/DarkTwinge-BalanceMod/extensions/"

func _init(modLoader = ModLoader):
	# (Adds new init effects)
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "singletons/player_run_data.gd")

	# Adds version number to title screen
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "ui/menus/pages/main_menu.gd")
	
	#y TODO and/or Disabled- Weighs weapon-set-favoring bonus based on how many of the weapons providing those sets you have
	#x-TODO-Re-implement: Turns exact-weapon picks into weapon-set picks if it can't find an exact-pick
	# Changes stat tooltip text to be more accurate (+extra decimal place(s) for Armor)
	# Remove King's smiley indicator for Tier-4 weapons you already have
	# New restricted item categories (Stand-still for Hiker, Attack Speed + Range for Bull), remove Chameleon from Dodge category
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "singletons/item_service.gd")
	
	# Slightly reduce the strength of armor
	# Gives Gun Mage an extra Sausage
	# Candy Bag doesn't go to useless stats
	#xx Fixes rounding for Fairy tooltip (Game variable behavior changed in 1.1.11)
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "singletons/run_data.gd")

	# Now applies Crazy's +Range to Crossbow/Sniper
	# Now applies Brawler's +AttackSpeed to Claw 
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "singletons/weapon_service.gd")
	
	# Bricks no longer break Wave 1
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "weapons/weapon.gd")
	
	# Adds Knockpack Piercing to the tooltip (for Minigun, also Harpoon)
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "weapons/weapon_stats/weapon_stats.gd")
	# No effect - Required to make the above not cause crashes on reloads due to saving into binary or somesuch nonsense
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "entities/units/pet/bonk_dog/bonk_dog.gd")
	
	# Fix Lightning Shiv bounce count
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "effects/weapons/projectiles_on_hit_effect.gd")
	
	# Color in reroll button on level ups that are for a guaranteed rarity
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "ui/menus/shop/reroll_button.gd")
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "ui/menus/ingame/upgrades_ui_player_container.gd")
	
	# Add new Druid poisoned-fruit-only effect
	# Tardigrade no longer used for hits that bypass invincibility i.e. self-damage
	# Louder SFX for Brick breaking
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "entities/units/player/player.gd")
	
	# Extra HP for Waves 17-19 Elites
	# Elite Damage tweaks for Waves 2-13
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "entities/units/enemies/bosses/boss.gd")
	
	# Ugly Tooth ignores Gobbler
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "entities/units/enemies/enemy.gd")
		
	#y New Padding Effect
	#y New Couch Negative Speed Effect
##	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "singletons/linked_stats.gd")
	
	#y Add new Padding effect
##	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "effects/items/gain_stat_for_every_stat_effect.gd")

	# Adds a new enemy-group to Horde waves to spawn Magicians for Wave 14/15
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "zones/wave_manager.gd")
	
	# Reduced Horde Wave profits
	# Tweak mat drops to be per-mat rather than per-enemy
	# Cyborg Transition SFX
	#y Save mats for new Padding effect
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "main.gd")
	
	# Adds new lower enemy cap effect (White Flag), applies to both queue and despawns
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "global/entity_spawner.gd")

	# Change text for Vorpal one-shot
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "visual_effects/floating_text/floating_text_manager.gd")

	# Adds another arg to explosions so they can also show the size
##NEWTODO: Why doesn't this work now, even if I just use the vanilla code.  Maybe re-check with a game update to make sure it didn't change between versions.
#	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "effects/weapons/exploding_effect.gd")
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "effects/items/item_exploding_effect.gd")
	
	# Tweak Incendiary Turret scaling -- was causing crashes when hover Bull, Glutton character select; try again sometime
####	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "effects/burning_data.gd")
	
	# Load up new and fixed descriptions
	ModLoaderMod.add_translation("res://mods-unpacked/DarkTwinge-BalanceMod/translations/BalanceMod.en.translation")
	
	# All DLC Changes are here
	ModLoaderMod.install_script_extension(BALMOD_DIR_E + "singletons/progress_data.gd")


func _ready()->void:
	var temp
	var temp_2

	## TEXT KEYS ##
	# Changed effects/text
	Text.keys_needing_operator.new_effect_gain_stat_for_every_different_stat = [0, 4]
	Text.keys_needing_operator.new_effect_damage_against_bosses = [0]
	Text.keys_needing_operator.effect_bounce_damage = [0]
	Text.keys_needing_operator.new_effect_item_box_gold = [0]
	Text.keys_needing_operator.new_effect_on_hit = [0]
	Text.keys_needing_operator.new_effect_gain_stat_end_of_wave = [0]
	Text.keys_needing_operator.new_effect_temp_stat_on_dodge = [0]
	Text.keys_needing_percent.new_effect_damage_against_bosses = [0]
	Text.keys_needing_percent.new_effect_burn_chance = [0]
	Text.keys_needing_percent.effect_bounce_damage = [0]
	Text.keys_needing_percent.new_effect_explode_melee = [0]
	Text.keys_needing_percent.new_effect_explode_custom = [0]
	Text.keys_needing_percent.new_effect_explode_on_consumable = [0]
	Text.keys_needing_percent.new_effect_explode_on_death = [0]
	Text.keys_needing_percent.new_effect_recycling_gains = [0]
	Text.keys_needing_percent.new_info_pos_stat_lifesteal = [0] 
	Text.keys_needing_percent.new_info_neg_stat_lifesteal = [0] 
	Text.keys_needing_percent.new_info_pos_stat_percent_damage = [0] 
	Text.keys_needing_percent.new_info_neg_stat_percent_damage = [0] 
	Text.keys_needing_percent.new_info_pos_stat_attack_speed = [0] 
	Text.keys_needing_percent.new_info_neg_stat_attack_speed = [0]
	Text.keys_needing_percent.new_info_pos_stat_luck = [0] 
	Text.keys_needing_percent.new_info_neg_stat_luck = [0] 
	Text.keys_needing_percent.new_info_pos_stat_armor = [0] 
	Text.keys_needing_percent.new_info_neg_stat_armor = [0]
	Text.keys_needing_percent.new_effect_enemy_fruit_drops = [0]
	
	
	# New effects
	Text.keys_needing_percent.bm_non_elemental_reduce_stat_gains = [1]
	Text.keys_needing_operator.bm_effect_unique_tier_iv_weapon_bonus = [0, 2]
	Text.keys_needing_percent.bm_max_enemy_limit = [0]
	Text.keys_needing_operator.bm_max_enemy_limit = [0]
	Text.keys_needing_percent.bm_effect_hp_start_next_wave = [0]
	Text.keys_needing_operator.bm_effect_hp_start_next_wave = [0]
##	Text.keys_needing_percent.bm_stats_next_wave_chance = [0]
##	Text.keys_needing_operator.bm_stats_next_wave_chance = [0]
	# This group for making descriptions shorter
	Text.keys_needing_percent.new_effect_increase_stat_gains = [1]
	Text.keys_needing_percent.new_effect_increase_stat_gains_all = [1]
	Text.keys_needing_percent.new_effect_reduce_stat_gains = [1]
	Text.keys_needing_percent.new_effect_reduce_stat_gains_all = [1]
	Text.keys_needing_operator.new_effect_gain_stat_for_every_tree = [0, 4]
	Text.keys_needing_percent.new_effect_convert_stat_temp_half_wave = [0]
	Text.keys_needing_operator.new_next_level_xp_needed = [0]
	Text.keys_needing_percent.new_next_level_xp_needed = [0]
	Text.keys_needing_operator.new_effect_consumable_stat_while_max = [0]
	
	
	## ENEMIES ##
	# Elite scenes to change behavior:
	# Hivemind Phase 2 cooldown nerf
	# Butcher range increase
	# Insect tweak
	# Gargoyle faster first attack
	var elite_scenes = {
		"elite_colossus":"res://mods-unpacked/DarkTwinge-BalanceMod/elites/colossus.tscn",
		"elite_butcher":"res://mods-unpacked/DarkTwinge-BalanceMod/elites/butcher.tscn",
		"elite_insect":"res://mods-unpacked/DarkTwinge-BalanceMod/elites/mantis.tscn",
		"elite_demon":"res://mods-unpacked/DarkTwinge-BalanceMod/elites/gargoyle.tscn"
	}
	###NEWTODO Verify Zone "0" is correctly Crash Zone
	for elite in ZoneService.get_elites_from_zone(0):
		if elite.my_id in elite_scenes.keys():
			elite.scene = load(elite_scenes[elite.my_id])

	# Rhino Elite
	temp = load("res://entities/units/enemies/crash_zone/elites/rhino/rhino_stats.tres")
	temp.speed = 275 	# 250
	
	# CZ Bosses
	temp = load("res://entities/units/enemies/crash_zone/bosses/predator/predator_stats.tres")
	temp.health_increase_each_wave = 875.0	# 750.0
	temp = load("res://entities/units/enemies/crash_zone/bosses/invoker/invoker_stats.tres")
	temp.health_increase_each_wave = 875.0	# 750.0
	
	# Fly
	temp = load("res://entities/units/enemies/crash_zone/basic/fly/fly_stats.tres")
	temp.health = 1												# 15
	temp.health_increase_each_wave = 9.0	# 4.0
	
	# Tentacle
	temp = load("res://entities/units/enemies/crash_zone/basic/tentacle/tentacle_stats.tres")
	temp.item_drop_chance = 0.03					# 0.02
	
	# Small Charger
	temp = load("res://entities/units/enemies/crash_zone/basic/charger/charger_stats.tres")
	temp.knockback_resistance = 0.75			# 0.8

	# Small Viking
	temp = load("res://entities/units/enemies/crash_zone/basic/horned_charger/horned_charger_stats.tres")
	temp.knockback_resistance = 0.75			# 0.8
		
	# Tall Bruiser
	temp = load("res://entities/units/enemies/crash_zone/basic/bruiser/bruiser_stats.tres")
	temp.knockback_resistance = 0.87			# 0.9

	# Tall Armored Bruiser
	temp = load("res://entities/units/enemies/crash_zone/basic/horned_bruiser/horned_bruiser_stats.tres")
	temp.knockback_resistance = 0.87			# 0.9

	# Hatched Slasher
	temp = load("res://entities/units/enemies/crash_zone/basic/slasher/slasher_stats.tres")
	temp.knockback_resistance = 0.87			# 0.9
	
	# Mad Slasher (NM)
	temp = load("res://entities/units/enemies/crash_zone/basic/mad_slasher/mad_slasher_stats.tres")
	temp.knockback_resistance = 0.87			# 0.9	
	
	# Lamprey Fish
	temp = load("res://entities/units/enemies/crash_zone/basic/lamprey/lamprey_stats.tres")
	temp.knockback_resistance = 0.93			# 0.95
	
	# Dread Magician (Nightmare)
	temp = load("res://entities/units/enemies/crash_zone/basic/dire_junkie/dire_junkie_stats.tres")
	temp.health = 2												# 15 (Reg Magician is 5)
	temp.health_increase_each_wave = 4.0	# 8.0 (Reg. Magician is 4.0)
	
	# Corrupted Buffer (Nightmare)
	temp = load("res://entities/units/enemies/crash_zone/basic/corrupted_buffer/corrupted_buffer_stats.tres")
	temp.damage_increase_each_wave = 0.7	# 1.0
	
	# Horned Spitter (NM)
	temp = load("res://entities/units/enemies/crash_zone/basic/horned_spitter/horned_spitter_stats.tres")
	temp.speed = 190											# 200
	
	# Looter
	temp = load("res://entities/units/enemies/crash_zone/basic/looter/looter_stats.tres")
	temp.knockback_resistance = 0.3				# 0.0
	
	# Gobbler
	temp = load("res://entities/units/enemies/crash_zone/basic/evil_mob/evil_mob.tres")
	temp.health = 1												# 5
	temp.speed = 360											# 350
	temp.speed_randomization = 40					# 50
	
	
	# Replace Gobbler & Horned Spitter with my version
	for zone in ZoneService.zones:
		for wave in zone.waves_data:
			for group in wave.groups_data:
				for unit in group.wave_units_data:
					#print(unit.unit_scene.get_path())
					if unit.unit_scene.get_path() == "res://entities/units/enemies/crash_zone/basic/evil_mob/evil_mob.tscn":
						unit.unit_scene = load("res://mods-unpacked/DarkTwinge-BalanceMod/enemies/evil_mob.tscn")
					if unit.unit_scene.get_path() == "res://entities/units/enemies/crash_zone/basic/horned_spitter/horned_spitter.tscn":
						unit.unit_scene = load("res://mods-unpacked/DarkTwinge-BalanceMod/enemies/horned_spitter.tscn")
##TODO
#		for unit in zone.endless_enemy_scenes:
#			if unit.unit_scene.get_path() == "res://entities/units/enemies/crash_zone/basic/evil_mob/evil_mob.tscn":
#				unit.unit_scene = load("res://mods-unpacked/DarkTwinge-BalanceMod/enemies/evil_mob.tscn")
	
	
	# Magician
	temp = load("res://entities/units/enemies/crash_zone/basic/junkie/junkie_item.tres")
	temp.name = "BM_JUNKIE_NAME"
	# Dread Magician
	temp = load("res://entities/units/enemies/crash_zone/basic/dire_junkie/dire_junkie_item.tres")
	temp.name = "BM_DIRE_JUNKIE_NAME"
	# Wizard Hat
	temp = load("res://entities/units/enemies/crash_zone/basic/spawner/spawner_item.tres")
	temp.name = "BM_SPAWNER_NAME"
	temp.behaviour_description = "BM_SPAWNER_BEHAVIOUR_DESCRIPTION"
	# Puffy Wizard Hat
	temp = load("res://entities/units/enemies/crash_zone/basic/bloated_spawner/bloated_spawner_item.tres")
	temp.name = "BM_BLOATED_SPAWNER_NAME"
	temp.behaviour_description = "BM_BLOATED_SPAWNER_BEHAVIOUR_DESCRIPTION"
	
	### WAVE SPAWNS - CRASH ZONE ###
	# xxGobbler minimum wave = 3 --- Doesn't work
	#temp = load("res://zones/zone_1_crash/000_all/group_3.tres")
	#temp.min_wave = 3						# 0
	
	# Wave 4 (Nightmare)
	temp = load("res://zones/zone_1_crash/004/d1_group_1.tres")
	temp.max_difficulty = 9999	# 5
	temp = load("res://zones/zone_1_crash/004/d6_group_horned_fly.tres")
	temp.spawn_timing = 20			# 15
	
	# Wave 6 (NM)
#	temp = load("res://zones/zone_1_crash/006/d6_unit_1.tres")
#	temp.max_number = 2					# 3
	
	# Wave 12
	temp = load("res://zones/zone_1_crash/012/d1_group_1.tres") # Healers
	temp_2 = load("res://zones/zone_1_crash/012/unit_2.tres")
	temp.wave_units_data.push_back(temp_2)  # Add a Mummy to the Healer group (+6 total)
	
	# Wave 14
	temp = load("res://zones/zone_1_crash/014/unit_5.tres")  # Magicians
	temp.max_number = 1     # 1-2 -> 1
	temp = load("res://zones/zone_1_crash/014/group_2.tres") # Helmets
	temp.repeating_interval = 6  # 5 (Total groups 18 -> 17)
	temp = load("res://zones/zone_1_crash/014/unit_2.tres")  # Helmets
	temp.min_number = 5     # 6 
	temp.max_number = 5     # 6
	# Adds one extra early group of edge Basics (120 total Basics -> 130)
	temp = load("res://zones/zone_1_crash/014/group_3.tres") # Basics
	temp.spawn_timing = 6   # 15
	temp.repeating_interval = 7 # 5
	temp = load("res://zones/zone_1_crash/014/unit_3.tres")
	temp.max_number = 7     # 6.0 -> 6.5
	
	# Wave 15
	temp = load("res://zones/zone_1_crash/015/unit_2.tres")  # Helmets
	temp.min_number = 5     # 6 
	temp.max_number = 5     # 6
	
	# Wave 16
	# Add 2 Fly alongside the Helmets + Buffers
	temp = load("res://zones/zone_1_crash/016/group_1.tres") # Helmets + Buffers
	temp.area = 725 # 500
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/waves/wave16_fly.tres")
	temp.wave_units_data.push_back(temp_2)
	# Adds 2 more groups of Bruisers starting earlier in the wave
	temp = load("res://zones/zone_1_crash/016/group_4.tres") # 1 Bruiser + 1 Armored Bruiser
	temp.reduce_repeating_interval = 1
	temp.repeating_interval = 5     # 3
	temp.min_repeating_interval = 3 # (1)
	temp.spawn_timing = 22				  # 32
	# Wave 16 (Nightmare)
	temp = load("res://zones/zone_1_crash/016/d6_group_1.tres")
	temp.min_repeating_interval = 2	# 1 (Horned Flys)
	
	# Wave 18 (Nightmare)
	# Corrupted Buffers
	temp = load("res://zones/zone_1_crash/018/d6_unit_2.tres")
	temp.min_number = 2							# 3
	temp.max_number = 2							# 4
	
	# Wave 20
	temp = load("res://zones/zone_1_crash/020/wave_20.tres")
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/waves/wave20_basic.tres")
	temp.groups_data.push_back(temp_2)
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/waves/wave20_fin.tres")
	temp.groups_data.push_back(temp_2)
	# Wave 20 (Nightmare)
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/waves/CZ-wave20_nm_egg.tres")
	temp.groups_data.push_back(temp_2)
	temp = load("res://zones/zone_1_crash/020/d6_group_1.tres")
	temp.repeating_interval = 13		# 15

	# Wave 14 & 15 Horde (Crash Zone)
##	# Basics 26x4 & Chasers 26x4 -> 0 & 0 for Wave 14/15
##	temp = load("res://zones/zone_1_crash/000_hordes/group_3b.tres")
##	temp.max_wave = 13    # Groups of 4 Chasers + 4 Basics in 2nd half removed for 14+15 to make more room for others
	temp = load("res://zones/zone_1_crash/000_hordes/group_4.tres")
	# Helmets 33x8.5 -> 31x6.5
	temp.repeating_interval = 3 
	temp.spawn_edge_of_map = true
	temp = load("res://zones/zone_1_crash/000_hordes/unit_3.tres") # Helmet
	temp.min_number = 6   # 8
	temp.max_number = 7   # 9
	temp = load("res://zones/zone_1_crash/000_hordes/group_5.tres")
	temp.min_wave = 13		# 15
	# Basic 28x4 -> 0
	temp_2 = load("res://zones/zone_1_crash/000_hordes/unit_1.tres") # Basic
	temp.wave_units_data.erase(temp_2) 
##	temp_2 = load("res://zones/zone_1_crash/000_hordes/unit_2.tres") # Chaser
##	temp.wave_units_data.erase(temp_2)
##	# (Leaving only 28x6.5 Fins)
	
	
	# (Hardcoded)
	temp = load("res://items/difficulties/6-Nightmare/difficulty_6_effect_9.tres")
	temp.text_key = "NEW_SHOP_INFLATION"


	## TIER-1 ITEMS ##
	temp = load("res://items/all/00_base_game/alien_tongue/alien_tongue_data.tres")
	temp.value = 22		# 25
	temp = load("res://items/all/00_base_game/alien_tongue/alien_tongue_effect_2.tres")
	temp.value = 2		# 1 (Knockback)	
	
	temp = load("res://items/all/00_base_game/baby_elephant/baby_elephant_data.tres")
	temp.value = 18		# 22
	
	temp = load("res://items/all/00_base_game/baby_gecko/baby_gecko_effect_0.tres")
	temp.value = 12   # 10 (Range)

	temp = load("res://items/all/00_base_game/bag/bag_data.tres")
	temp.value = 19   # 15
	temp.tags.push_back("exploration_cryptid")
	temp = load("res://items/all/00_base_game/bag/bag_effect_1.tres")
	temp.text_key = "new_effect_item_box_gold"
	
	temp = load("res://items/all/00_base_game/beanie/beanie_effect_2.tres")
	temp.value = -7  # -6 (Range)
	
	temp = load("res://items/all/00_base_game/book/book_data.tres")
	temp.value = 16  # 15

	temp = load("res://items/all/00_base_game/boxing_glove/boxing_glove_effect_1.tres")
	temp.value = 4  # 3 (Knockback)

	temp = load("res://items/all/00_base_game/broken_mouth/broken_mouth_data.tres")
	temp.value = 26   # 25

	temp = load("res://items/all/00_base_game/cake/cake_data.tres")
	temp.value = 16   # 15

	temp = load("res://items/all/00_base_game/coupon/coupon_data.tres")
	temp.value = 20   # 15
	
	temp = load("res://items/all/00_base_game/cute_monkey/cute_monkey_data.tres")
	temp.value = 31  # 25
	
	temp = load("res://items/all/00_base_game/duct_tape/duct_tape_data.tres")
	temp.value = 18  # 20 
	
	temp = load("res://items/all/00_base_game/fertilizer/fertilizer_data.tres")
	temp.value = 17  # 15
	temp = load("res://items/all/00_base_game/fertilizer/fertilizer_effect_1.tres")
	temp.value = 7   # 8 (Harvesting)
	
	temp = load("res://items/all/02_new_dawn/fresh_meat/fresh_meat_data.tres")
	temp.can_be_looted = false
	
	temp = load("res://items/all/00_base_game/glasses/glasses_data.tres")
	temp.value = 21		# 20
	temp = load("res://items/all/00_base_game/glasses/glasses_effect_1.tres")
	temp.value = 25		# 20 (Range)
	
	temp = load("res://items/all/00_base_game/gummy_berserker/gummy_berserker_data.tres")
	temp.value = 24		# 25
	temp = load("res://items/all/00_base_game/gummy_berserker/gummy_berserker_effect_2.tres")
	temp.value = 30		# 25 (Range)
	
	temp = load("res://items/all/00_base_game/head_injury/head_injury_effect_1.tres")
	temp.value = 7   # 6 (Damage%)
	temp = load("res://items/all/00_base_game/head_injury/head_injury_effect_2.tres")
	temp.key = "stat_speed"
	temp.value = -2  # -8 Range -> -2 Speed
	
	temp = load("res://items/all/00_base_game/hedgehog/hedgehog_data.tres")
	temp.value = 23  # 30

	temp = load("res://items/all/00_base_game/helmet/helmet_data.tres")
	temp.value = 19  # 15
	temp = load("res://items/all/00_base_game/helmet/helmet_effect_2.tres")
	temp.key = "stat_range"
	temp.value = -10 # -2 Speed -> -10 Range
	
	temp = load("res://items/all/00_base_game/landmines/landmines_data.tres")
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/landmine_size_text.tres")
	temp.effects.push_back(temp_2) # Add explosion size text
	temp = load("res://items/all/00_base_game/landmines/landmines_effect_1.tres")
	temp.spawn_cooldown = 10 # 12
	## THIS TOOLTIP IS HARDCODED
	temp = load("res://items/all/00_base_game/landmines/landmine_exploding_effect.tres")
	temp.scale = 1.9	# 1.75
	temp = load("res://items/all/00_base_game/landmines/landmine_stats.tres")
	temp.damage = 12	# 10
	
	temp = load("res://items/all/00_base_game/lemonade/lemonade_data.tres")
	temp.value = 16		# 15
	
	temp = load("res://items/all/00_base_game/lens/lens_effect_2.tres")
	temp.value = -10  # -5 (Range)
	
	temp = load("res://items/all/00_base_game/lost_duck/lost_duck_effect_1.tres")
	temp.value = 9		# 8 (Luck)
	
	temp = load("res://items/all/00_base_game/lumberjack_shirt/lumberjack_shirt_data.tres")
	temp.value = 10		# 15

	temp = load("res://items/all/00_base_game/mutation/mutation_data.tres")
	temp.value = 24		# 25
	temp = load("res://items/all/00_base_game/mutation/mutation_effect_3.tres")
	temp.value = -2		# -3 (Knockback)

	temp = load("res://items/all/00_base_game/pencil/pencil_data.tres")
	temp.value = 9		# 8
	temp.tags = [ "stat_engineering", "stat_crit_chance" ]
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/book-added_crit.tres")
	temp.effects.push_back(temp_2) # Added +2% Crit
	
	temp = load("res://items/all/00_base_game/propeller_hat/propeller_hat_data.tres")
	temp.value = 25		# 28
	
	temp = load("res://items/all/03_paws_n_claws/ratzilla/ratzilla.tres")
	temp.value = 25		# 30
	
	temp = load("res://items/all/00_base_game/scar/scar_data.tres")
	temp.value = 24		# 25
	temp = load("res://items/all/00_base_game/scar/scar_effect_2.tres")
	temp.value = -11	# -8 (Range)
	
	temp = load("res://items/all/00_base_game/scared_sausage/scared_sausage_data.tres")
	temp.value = 20		# 25
	temp = load("res://items/all/00_base_game/scared_sausage/scared_sausage_effect_1.tres")
	temp.text_key = "NEW_EFFECT_BURN_CHANCE"
	
	temp = load("res://items/all/00_base_game/sharp_bullet/sharp_bullet_data.tres")
	temp.value = 24		# 25
	temp = load("res://items/all/00_base_game/sharp_bullet/sharp_bullet_effect_4.tres")
	temp.value = -2		# -3
	
	temp = load("res://items/all/00_base_game/snake/snake_data.tres")
	temp.value = 23  # 25	
	temp.max_nb = 3  # -1	

	temp = load("res://items/all/00_base_game/terrified_onion/terrified_onion_data.tres")
	temp.value = 12  # 15

	temp = load("res://items/all/00_base_game/tree/tree_data.tres")
	temp.tags.push_back("exploration_cryptid")
	temp.value = 16		# 15
	
	temp = load("res://entities/structures/turret/turret_stats.tres")
	temp.damage = 12	# 10
	
	temp = load("res://items/all/00_base_game/ugly_tooth/ugly_tooth_effect_1.tres")
	temp.value = 7		# 5
	temp = load("res://items/all/00_base_game/ugly_tooth/ugly_tooth_effect_2.tres")
	temp.value = -2		# -3 (Speed)

	temp = load("res://items/all/00_base_game/weird_food/weird_food_data.tres")
	temp.value = 24		# 20
	temp = load("res://items/all/00_base_game/weird_food/weird_food_effect_3.tres")
	temp.key = "stat_speed"	# Dodge
	
	temp = load("res://items/all/00_base_game/weird_ghost/weird_ghost_data.tres")
	temp.value = 11		# 12
	temp = load("res://items/all/00_base_game/weird_ghost/weird_ghost_effect_2.tres")
	temp.value = -90	# -100  !!! If changed, also change in dlc_1_data
	temp.effect_sign = 3 # 1
	temp.text_key = "BM_EFFECT_HP_START_NEXT_WAVE"
	

	## TIER-2 ITEMS ##
	temp = load("res://items/all/00_base_game/acid/acid_data.tres")
	temp.value = 63   # 65

	temp = load("res://items/all/00_base_game/alien_eyes/alien_eyes_data.tres")
	temp.value = 47		# 50
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/alien_eyes_range_malus.tres")
	temp.effects.push_back(temp_2) # -8 Range
	temp = load("res://items/all/00_base_game/alien_eyes/alien_eyes_stats.tres")
	temp.damage = 3		# 1
	
	temp = load("res://items/all/00_base_game/bait/bait_data.tres")
	temp.value = 26		# 25
	
	temp = load("res://items/all/00_base_game/bait/bait_effect_2.tres")
	temp.effect_sign = 2	# 3
	
	temp = load("res://items/all/00_base_game/banner/banner_effect_1.tres")
	temp.value = 25   # 20 (Range)
	
	temp = load("res://items/all/00_base_game/blindfold/blindfold_data.tres")
	temp.value = 42		# 45
	temp = load("res://items/all/00_base_game/blindfold/blindfold_effect_3.tres")
	temp.value = -18  # -15 (Range)

	temp = load("res://items/all/00_base_game/black_belt/black_belt_effect_1.tres")
	temp.value = 30   # 25 (XP Gain)
	
	temp = load("res://items/all/00_base_game/blood_leech/blood_leech_data.tres")
	temp.value = 38   # 45

	temp = load("res://entities/units/pet/bonk_dog/bonk_dog_weapon_stats.tres")
	temp.scaling_stats = [ [ "stat_melee_damage", 0.5 ] ]	# 0.6
	temp.cooldown = 30		# 28

	temp = load("res://items/all/03_paws_n_claws/bot_o_mine/bot_o_mine.tres")
	temp.value = 57				# 55
	temp.tier = 2					# 1
	temp = load("res://entities/units/pet/bot_o_mine/bot_o_mine_weapon_stats.tres")
	temp.cooldown = 35		# 32
	temp.scaling_stats = [ [ "stat_engineering", 0.75 ] ]	# 1.0

	temp = load("res://items/all/00_base_game/campfire/campfire_data.tres")
	temp.value = 39   # 40
	temp = load("res://items/all/00_base_game/campfire/campfire_effect_4.tres")
	temp.value = 20		# 50 (Fog reduction)

	temp = load("res://entities/units/pet/catling_gun/catling_gun_weapon_stats.tres")
	temp.scaling_stats = [ [ "stat_ranged_damage", 0.5 ] ]	# 0.6
	temp.cooldown = 60		# 55

	temp = load("res://items/all/00_base_game/celery_tea/celery_tea_data.tres")
	temp.value = 32   # 35
	temp = load("res://items/all/00_base_game/celery_tea/effects/celery_tea_effect_1.tres")
	temp.value = 60		# 100 (Extra Enemy HP)

	temp = load("res://items/all/00_base_game/clockwork_wasp/clockwork_wasp_data.tres")
	temp.value = 46   # 45
	
	temp = load("res://items/all/00_base_game/cog/cog_effect_2.tres")
	temp.value = -1		# -4 (Damage%)
	
	temp = load("res://items/all/00_base_game/cyclops_worm/cyclops_worm_effect_2.tres")
	temp.value = -16  # -12 (Range)
	
	temp = load("res://items/all/00_base_game/dangerous_bunny/dangerous_bunny_data.tres")
	temp.value = 34   # 30

	temp = load("res://items/all/03_paws_n_claws/doc_moth/doc_moth.tres")
	temp.tier = 2					# 1
	
	temp = load("res://items/all/00_base_game/energy_bracelet/energy_bracelet_effect_1.tres")
	temp.value = 5    # 4 (Crit Chance)
	
	# Garden
	temp = load("res://items/all/00_base_game/garden/garden_effect_1.tres")
	temp.text_key = "new_effect_garden"
	
	temp = load("res://items/all/00_base_game/ice_cube/ice_cube_data.tres")
	temp.value = 46		# 50
	
	temp = load("res://items/all/02_new_dawn/fruit_basket/fruit_basket_data.tres")
	temp.value = 58		# 45
	temp.max_nb = 3		# 4
	temp = load("res://items/all/02_new_dawn/fruit_basket/fruit_basket_effect_1.tres")
	temp.value = 2		# 1 (% chance to drop fruit)
	temp.text_key = "new_effect_enemy_fruit_drops"
	temp = load("res://items/all/02_new_dawn/fruit_basket/fruit_basket_effect_2.tres")
	temp.value = -6
	temp.key = "stat_percent_damage"	# -3 HP Regen -> -6 Damage%
	
	
	temp = load("res://items/all/00_base_game/gambling_token/gambling_token_effect_1.tres")
	temp.value = 9		# 8 (Dodge)
	
	# Incendiary Turret
	temp = load("res://items/all/00_base_game/turret_flame/turret_flame_data.tres")
	temp.value = 38		# 40
	temp = load("res://items/all/00_base_game/turret_flame/turret_flame_burning_data.tres")
	temp.scaling_stats = [ [ "stat_engineering", 0.35 ] ]		# 0.33
	
	temp = load("res://items/all/00_base_game/leather_vest/leather_vest_data.tres")
	temp.value = 49		# 45

	temp = load("res://items/all/00_base_game/little_frog/little_frog_data.tres")
	temp.value = 35		# 45
	temp = load("res://items/all/00_base_game/little_frog/little_frog_effect_1.tres")
	temp.value = 30		# 20 (Pickup Range)
	
	temp = load("res://items/all/00_base_game/little_muscley_dude/little_muscley_dude_effect_3.tres")
	temp.value = -18  # -15 (Range)

	temp = load("res://items/all/00_base_game/lure/lure_data.tres")
	temp.value = 41  # 34
			
	temp = load("res://items/all/00_base_game/medal/medal_data.tres")
	temp.value = 62  # 55
	temp = load("res://items/all/00_base_game/medal/medal_effect_5.tres")
	temp.value = -3  # -4 (Crit%)
	
	temp = load("res://items/all/00_base_game/metal_detector/metal_detector_effect_4.tres")
	temp.value = -4  # -5 (Damage%)
	
	temp = load("res://items/all/00_base_game/metal_plate/metal_plate_data.tres")
	temp.value = 45  # 40
	
	temp = load("res://items/all/00_base_game/missile/missile_effect_1.tres")
	temp.value = 11  # 10 (Damage%)
	
	temp = load("res://items/all/00_base_game/piggy_bank/piggy_bank_data.tres")
	temp.value = 38		# 40
	
	temp = load("res://items/all/00_base_game/pocket_factory/pocket_factory_data.tres")
	temp.value = 70		# 75
	temp_2 = load("res://items/all/00_base_game/tree/tree_effect_1.tres")
	temp.effects.insert(1,temp_2)
	
	temp = load("res://items/all/00_base_game/pumpkin/pumpkin_data.tres")
	temp.value = 35		# 40
	temp.max_nb = 8		# -1
	temp_2 = load("res://items/all/00_base_game/pumpkin/pumpkin_effect_2.tres")
	temp.effects.erase(temp_2)     # Remove -2% Damage penalty
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/pumpkin_bounce.tres")
	temp.effects.push_back(temp_2) # Add +15% Bounce Damage

	temp = load("res://items/all/00_base_game/recycling_machine/recycling_machine_data.tres")
	temp.value = 32		# 35
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/recycling_machine_malus.tres")
	temp.effects.push_back(temp_2) # -1 HP Regen
	temp = load("res://items/all/00_base_game/recycling_machine/recycling_machine_effect_1.tres")
	temp.text_key = "new_effect_recycling_gains"
	
	temp = load("res://items/all/00_base_game/reinforced_steel/effects/reinforced_steel_effect_1.tres")
	temp.value = 4	 # 3 (Engineering)
	
	temp = load("res://items/all/00_base_game/riposte/riposte_data.tres")
	temp.value = 34  # 40
	
	temp = load("res://items/all/00_base_game/ritual/ritual_data.tres")
	temp.value = 57  # 60

	temp = load("res://items/all/00_base_game/scope/scope_effect_2.tres")
	temp.value = 40  # 25 (Range)

	temp = load("res://items/all/00_base_game/shady_potion/shady_potion_effect_1.tres")
	temp.value = 19  # 20 (Luck)

	temp = load("res://items/all/00_base_game/small_magazine/small_magazine_data.tres")
	temp.value = 64		# 60
	temp = load("res://items/all/00_base_game/small_magazine/small_magazine_effect_3.tres")
	temp.value = -5		# -6
	
	temp = load("res://items/all/00_base_game/snail/snail_effect_1.tres")
	temp.value = -10  # -8 (Enemy Speed)
	temp = load("res://items/all/00_base_game/snail/snail_effect_2.tres")
	temp.key = "stat_attack_speed"
	temp.value = -4		# -3 Speed -> -4 AtkSpd
	
	temp = load("res://items/all/00_base_game/snowball/snowball_data.tres")
	temp.value = 43		# 50
	
	temp = load("res://items/all/00_base_game/spicy_sauce/spicy_sauce_data.tres")
	temp.tags = [ "stat_max_hp", "consumable", "explosive" ]	# (Luck -> Consumables)
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/rip_sauce_clarify_effect.tres")
	temp.effects.append(temp_2)	
	temp = load("res://items/all/00_base_game/spicy_sauce/spicy_sauce_effect_1.tres")
	temp.scale = 1.4   # 1.25 (Explosion Size)
	temp.text_key = "new_effect_explode_on_consumable"
	temp = load("res://items/all/00_base_game/spicy_sauce/spicy_sauce_stats.tres")
	temp.crit_chance = 0.01  # 0 (Crit Chance)

	temp = load("res://items/all/00_base_game/tentacle/tentacle_data.tres")
	temp.value = 39  # 35
	
	temp = load("res://items/all/00_base_game/wheelbarrow/wheelbarrow_data.tres")
	temp.value = 38  # 40	
	
	temp = load("res://items/all/00_base_game/whetstone/whetstone_data.tres")
	temp.value = 42  # 40
	
	temp = load("res://items/all/00_base_game/white_flag/white_flag_data.tres")
	temp.value = 30  # 40
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/white_flag_reduced_cap.tres")
	temp.effects.append(temp_2)		
	temp = load("res://items/all/00_base_game/white_flag/white_flag_effect_1.tres")
	temp.value = 6   # 5 (Harvesting)


	## TIER-3 ITEMS ##
	temp = load("res://items/all/00_base_game/adrenaline/adrenaline_effect_1.tres")
	temp.value = 7		# 5

	temp = load("res://items/all/00_base_game/alien_magic/alien_magic_data.tres")
	temp.value = 83		# 85
	
	temp = load("res://items/all/00_base_game/alloy/alloy_effect_1.tres")
	temp.value = 5		# 3 (Melee Damage)
	temp = load("res://items/all/00_base_game/alloy/alloy_effect_5.tres")
	temp.value = -5		# -6 (Dodge)
	
	temp = load("res://items/all/00_base_game/baby_with_a_beard/baby_with_a_beard_effect_1.tres")
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/weapons/baby_beard_weapon_stats.tres")
	temp.weapon_stats = temp_2 # Ranged Damage scaling 100% -> 75%
	
	temp = load("res://items/all/00_base_game/ball_and_chain/ball_and_chain_data.tres")
	temp.value = 78		# 75
	
	temp = load("res://items/all/00_base_game/bandana/bandana_data.tres")
	temp.value = 70		# 75
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/bandana-piercing_damage.tres")
	temp.effects.insert(1, temp_2)
	temp = load("res://items/all/00_base_game/bandana/bandana_effect_2.tres")
	temp.value = -8		# -10 (-Damage%)
	
	temp = load("res://items/all/00_base_game/barricade/barricade_data.tres")
	temp.value = 63		# 75
	temp_2 = load("res://items/all/00_base_game/barricade/barricade_effect_0.tres")
	temp.effects.erase(temp_2)
	temp.effects.insert(1, temp_2)
	temp_2.value = 4	# 3 (Knockback)
	temp = load("res://items/all/00_base_game/barricade/barricade_effect_1.tres")
	temp.value = 10		# 8
	temp = load("res://items/all/00_base_game/barricade/barricade_effect_2.tres")
	temp.value = -3		# -5 (Speed)
	
	temp = load("res://items/all/00_base_game/blood_donation/blood_donation_data.tres")
	temp.value = 40  # 50
	
	temp = load("res://items/all/00_base_game/bowler_hat/bowler_hat_data.tres")
	temp.value = 70  # 75
	temp = load("res://items/all/00_base_game/bowler_hat/bowler_hat_effect_1.tres")
	temp.value = 21  # 15 (Luck)
	
	temp = load("res://items/all/00_base_game/candle/candle_data.tres")
	temp.value = 42  # 65
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/candle_reduce_damage.tres")
	temp.effects.insert(2, temp_2)
	temp = load("res://items/all/00_base_game/candle/candle_effect_1.tres")
	temp.value = 2   # 4 (Elemental Damage)
	temp = load("res://items/all/00_base_game/candle/candle_effect_4.tres")
	temp.key = "stat_attack_speed"
	temp.value = -4  # -5 (Damage -> Attack Speed)
	temp = load("res://items/all/00_base_game/candle/candle_effect_5.tres")
	temp.value = 15		# 25 (Fog)

	# Candy Bag
#	temp = load("res://items/all/02_new_dawn/candy_bag/candy_bag_data.tres")
#	temp.value = 74		# 70
#	temp_2 = load("res://items/all/02_new_dawn/candy_bag/candy_bag_effect_1.tres")
#	temp.effects.erase(temp_2) # Remove elite spawn chance
#	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/candy_bag-enemy_damage.tres")
#	temp.effects.push_back(temp_2) # Add 25% extra enemy damage for one wave
#	temp = load("res://items/all/02_new_dawn/candy_bag/candy_bag_effect_0.tres")
#	temp.value = 5		# 8
	
	temp = load("res://items/all/00_base_game/chameleon/chameleon_data.tres")
	temp.tier = 1			# 2
	temp.value = 51		# 70
	temp.tags = [ "stat_dodge", "stand_still", "stat_luck" ]
	temp = load("res://items/all/00_base_game/chameleon/chameleon_effect_0.tres")
	temp.value = 4		# 3 (Dodge)
	temp = load("res://items/all/00_base_game/chameleon/chameleon_effect_1.tres")
	temp.key = "stat_luck"
	temp.value = 50		# 20 Stand-still Dodge -> Stand-still Luck

	temp = load("res://items/all/00_base_game/community_support/community_support_data.tres")
	temp.value = 70  # 75
	
	temp = load("res://items/all/00_base_game/crown/crown_data.tres")
	temp.value = 65  # 70
	
	# Fairy
	temp = load("res://items/all/00_base_game/fairy/fairy_data.tres")
	temp.value = 88  # 85
#	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/fairy_count_tier1s.tres")
#	temp.effects.insert(1, temp_2)
	temp = load("res://items/all/00_base_game/fairy/fairy_effect_1.tres")
	temp.value = 2   # 1 (HP Regen Gained)
	temp.nb_stat_scaled = 3 # 1 (Items Required)
	temp.text_key = "NEW_EFFECT_GAIN_STAT_FOR_EVERY_DIFFERENT_STAT"
	temp = load("res://items/all/00_base_game/fairy/fairy_effect_2.tres")
	temp.key = "stat_max_hp"	# (-3 HP Regen -> -3 Max HP)
	
	# Fin
	temp = load("res://items/all/00_base_game/fin/fin_data.tres")
	temp.value = 64		# 65
	temp = load("res://items/all/00_base_game/fin/fin_effect_1.tres")
	temp.value = 9		# 10 (Speed)
	temp = load("res://items/all/00_base_game/fin/fin_effect_3.tres")
	temp.value = -9		# -8 (Luck)
	
	# Glass Cannon
	temp = load("res://items/all/00_base_game/glass_cannon/glass_cannon_data.tres")
	temp.value = 70		# 75
	
	# Ghost Outfit
	temp = load("res://items/all/02_new_dawn/ghost_outfit/ghost_outfit_data.tres")
	temp.value = 77		# 80
	temp = load("res://items/all/02_new_dawn/ghost_outfit/ghost_outfit_effect_4.tres")
	temp.key = "stat_max_hp"
	temp.value = -3 	# -3 Armor -> -3 HP
	
	# Honey
	temp = load("res://items/all/00_base_game/honey/honey_data.tres")
	temp.value = 51		# 70
	temp_2 = load("res://items/all/00_base_game/honey/effects/honey_effect_4.tres")
	temp.effects.erase(temp_2) # Remove Dodge penalty
	temp = load("res://items/all/00_base_game/honey/effects/honey_effect_2.tres")
	temp.value = 10		# 5 (Explosion Size)
	temp = load("res://items/all/00_base_game/honey/effects/honey_effect_0.tres")
	temp.value = 2		# 3 (Ranged Damage)
	temp = load("res://items/all/00_base_game/honey/effects/honey_effect_3.tres")
	temp.key = "stat_range"
	temp.value = -20	# -3 Speed -> -20 Range
	
	temp = load("res://items/all/00_base_game/hunting_trophy/hunting_trophy_data.tres")
	temp.value = 60  # 55
	
	temp = load("res://items/all/00_base_game/improved_tools/improved_tools_data.tres")
	temp.value = 63	 # 70
	
	# Laser Turret
	temp = load("res://entities/structures/turret/laser/laser_turret_stats.tres")
	temp.crit_damage = 2.5	# 2.0
	
	temp = load("res://items/all/00_base_game/lucky_charm/lucky_charm_data.tres")
	temp.value = 70  # 75
	
	temp = load("res://items/all/00_base_game/peacock/peacock_data.tres")
	temp.value = 47  # 50
	
	temp = load("res://items/all/00_base_game/pile_of_books/pile_of_books_data.tres")
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/pile_of_books_crit_note.tres")
	temp.effects.append(temp_2)
	
	temp = load("res://items/all/00_base_game/plastic_explosive/plastic_explosive_data.tres")
	temp.value = 51		# 60
	
	temp = load("res://items/all/00_base_game/poisonous_tonic/poisonous_tonic_effect_3.tres")
	temp.value = 27		# 15 (Range)

	temp = load("res://items/all/00_base_game/power_generator/power_generator_data.tres")
	temp.value = 59		# 65
	temp_2 = load("res://items/all/00_base_game/power_generator/power_generator_effect_2.tres")
	temp.effects.erase(temp_2) # Remove -Damage%
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/power_generator_2_max_hp_malus.tres")
	temp.effects.push_back(temp_2) # -1 HP per 6% Speed

	temp = load("res://items/all/00_base_game/rip_and_tear/rip_and_tear_data.tres")
	temp.value = 61		# 65
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/rip_sauce_clarify_effect.tres")
	temp.effects.append(temp_2)
	temp = load("res://items/all/00_base_game/rip_and_tear/rip_and_tear_stats.tres")
	temp.crit_chance = 0.01  # 0 (Crit Chance)
	temp = load("res://items/all/00_base_game/rip_and_tear/rip_and_tear_effect_1.tres")
	temp.text_key = "new_effect_explode_on_death"
	
	temp = load("res://items/all/00_base_game/shackles/shackles_data.tres")
	temp.value = 88  # 80
	temp = load("res://items/all/00_base_game/shackles/shackles_effect_3.tres")
	temp.value = 88  # 80 (Range)

	temp = load("res://items/all/00_base_game/shmoop/shmoop_data.tres")
	temp.value = 61  # 60
	temp.tags = [ "stat_max_hp", "stat_lifesteal" ]
	temp = load("res://items/all/00_base_game/shmoop/shmoop_effect_2.tres")
	temp.key = "stat_lifesteal"		# Was HP Regen
	
	temp = load("res://items/all/00_base_game/statue/statue_data.tres")
	temp.value = 54  # 60
	
	temp = load("res://items/all/00_base_game/stone_skin/stone_skin_effect_2.tres")
	temp.value = -7		# -6 (AtkSpd)
	
	temp = load("res://items/all/00_base_game/strange_book/strange_book_data.tres")
	temp.value = 60  # 70
	
	temp = load("res://items/all/00_base_game/tardigrade/tardigrade_data.tres")
	temp.value = 40  # 50
	temp.tags.push_back("stat_dodge")
	temp = load("res://items/all/00_base_game/tardigrade/tardigrade_effect_1.tres")
	temp.text_key = "bm_effect_hit_protection"

	temp = load("res://items/all/00_base_game/toolbox/toolbox_effect_1.tres")
	temp.value = 7   # 6 (Engineering)
	temp = load("res://items/all/00_base_game/toolbox/toolbox_effect_2.tres")
	temp.value = -5  # -8 (Attack Speed)

	# Triangle of Power
	temp = load("res://items/all/00_base_game/triangle_of_power/triangle_of_power_data.tres")
	temp.tags = [ "stat_percent_damage", "stat_dodge" ]	# Added Dodge
	temp = load("res://items/all/00_base_game/triangle_of_power/triangle_of_power_effect_2.tres")
	temp.key = "stat_dodge"
	temp.value = 4				# 1 Armor -> 4 Dodge
	temp = load("res://items/all/00_base_game/triangle_of_power/triangle_of_power_effect_3.tres")
	temp.text_key = "new_effect_on_hit"	
	
	# Tyler
	temp = load("res://entities/structures/turret/tyler/tyler_stats.tres")
	temp.scaling_stats = [ [ "stat_engineering", 1.0 ], [ "stat_elemental_damage", 1.0 ] ]	# 0.9, 0.9
	
	temp = load("res://items/all/00_base_game/vigilante_ring/vigilante_ring_data.tres")
	temp.value = 72  # 92
	
	temp = load("res://items/all/00_base_game/wandering_bot/wandering_bot_data.tres")
	temp.value = 38  # 60
	
	temp = load("res://items/all/00_base_game/warrior_helmet/warrior_helmet_data.tres")
	temp.value = 82		# 80
	
	temp = load("res://items/all/00_base_game/wheat/wheat_data.tres")
	temp.value = 82  # 85
	temp = load("res://items/all/00_base_game/wheat/wheat_effect_3.tres")
	temp.value = 15  # 10 (Harvesting)
	
	temp = load("res://items/all/00_base_game/wings/wings_effect_2.tres")
	temp.value = 33  # 30 (Range)
	
	temp = load("res://items/all/00_base_game/wisdom/wisdom_data.tres")
	temp.value = 76  # 85
	

	## TIER-4 ITEMS ##
	# Hourglass
	temp = load("res://items/all/02_new_dawn/hourglass/hourglass_effect_2.tres")
	temp.value = -90	# -100  !!! If changed, also change in dlc_1_data
	temp.effect_sign = 3 # 1
	temp.text_key = "BM_EFFECT_HP_START_NEXT_WAVE"
	temp = load("res://items/all/02_new_dawn/hourglass/broken_hourglass_effect_2.tres")
	temp.value = -90	# -100  !!! If changed, also change in dlc_1_data
	temp.effect_sign = 3 # 1
	temp.text_key = "BM_EFFECT_HP_START_NEXT_WAVE"
	
	
	# Diploma
	temp = load("res://items/all/00_base_game/diploma/diploma_effect_2.tres")
	temp.value = 60   # 50 (XP Gain)
	
	# Esty's Couch
	temp = load("res://items/all/00_base_game/estys_couch/estys_couch_data.tres")
	temp.value = 90		# 100
	temp.tags = [ "stat_hp_regeneration" ]	# Removed HP
	
	# Explosive Shells
	temp = load("res://items/all/00_base_game/explosive_shells/explosive_shells_effect_1.tres")
	temp.value = 45   # 60 (Explosion Damage)	
	temp = load("res://items/all/00_base_game/explosive_shells/explosive_shells_effect_1b.tres")
	temp.value = 20   # 15 (Explosion Size)	
	temp = load("res://items/all/00_base_game/explosive_shells/explosive_shells_effect_2.tres")
	temp.key = "stat_armor"
	temp.value = -1   # -15 Damage% -> -1 Armor
	
	# Explosive Turret
	temp = load("res://entities/structures/turret/rocket/rocket_turret_stats.tres")
	temp.damage = 28			# 25
	temp.accuracy = 0.65	# 0.6
	temp = load("res://items/all/00_base_game/turret_rocket/turret_rocket_data.tres")
	## THIS TOOLTIP IS HARDCODED
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/explosive_turret_size_text.tres")
	temp.effects.push_back(temp_2) # Add explosion size text
	
	# Exoskeleton
	temp = load("res://items/all/00_base_game/exoskeleton/exoskeleton_data.tres")
	temp.value = 95		# 90
	
	# Extra Stomach
	temp = load("res://items/all/00_base_game/extra_stomach/extra_stomach_data.tres")
	temp.value = 105	# 100
	temp.tags = [ "stat_max_hp", "consumable" ]	# (HP & Luck -> HP & Consumables)
	
	# Focus
	temp = load("res://items/all/00_base_game/focus/focus_data.tres")
	temp.value = 104  # 110
	temp = load("res://items/all/00_base_game/focus/focus_effect_2.tres")
	temp.value = -4   # -3 (AtkSpd per weapon)
	
	# Gnome
	temp = load("res://items/all/00_base_game/gnome/gnome_effect_1.tres")
	temp.value = 12   # 10 (Melee Damage)	
	temp = load("res://items/all/00_base_game/gnome/gnome_effect_2.tres")
	temp.value = 8    # 10 (Elemental Damage)
	temp = load("res://items/all/00_base_game/gnome/gnome_effect_3.tres")
	temp.value = -25  # -20 (Range)
	
	# Gobbler's Hat
	temp = load("res://items/all/02_new_dawn/evil_hat/evil_hat.tres")
	temp.value = 110	# 130
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/gobbler_hat-armor_malus.tres")
	temp.effects.push_back(temp_2) # -2 Armor
	temp = load("res://items/all/02_new_dawn/evil_hat/evil_hat_effect_0.tres")
	temp.value = 50				# 70 (+Mat Drops)
	temp = load("res://items/all/02_new_dawn/evil_hat/evil_hat_effect_1.tres")
	temp.value = -8				# -15 (Speed)
	temp = load("res://items/all/02_new_dawn/evil_hat/evil_hat_effect_2.tres")
	temp.value = -5		# -10 (Dodge)
	
	# Greek Fire
	temp = load("res://items/all/00_base_game/greek_fire/greek_fire_data.tres")
	temp.value = 105	# 100
	temp = load("res://items/all/00_base_game/greek_fire/effects/greek_fire_effect_1.tres")
	temp.value = 20		# 75
	
	# Heavy Bullets
	temp = load("res://items/all/00_base_game/heavy_bullets/heavy_bullets_data.tres")
	temp.value = 95   # 100
	temp.tags = [ "stat_ranged_damage", "stat_percent_damage", "stat_crit_chance" ]
	temp_2 = load("res://items/all/00_base_game/heavy_bullets/heavy_bullets_effect_5.tres")
	temp.effects.erase(temp_2)		 # -5% Crit -v
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/heavy_bullets_accuracy_malus.tres")
	temp.effects.push_back(temp_2) # -30% Accuracy
	temp = load("res://items/all/00_base_game/heavy_bullets/heavy_bullets_effect_3.tres")
	temp.key = "stat_crit_chance"
	temp.value = 5   # 10 Range -> 5% Crit Chance

	# Jetpack
	temp = load("res://items/all/00_base_game/jetpack/jetpack_data.tres")
	temp.value = 96  # 100
	temp = load("res://items/all/00_base_game/jetpack/jetpack_effect_3.tres")
	temp.value = -3  # -5 (HP)

	# Lucky Coin
	temp = load("res://items/all/00_base_game/lucky_coin/lucky_coin_data.tres")
	temp.value = 70  # 105
	temp = load("res://items/all/00_base_game/lucky_coin/lucky_coin_effect_2.tres")
	temp.value = -1  # -2 (Armor)

	# Mammoth
	temp = load("res://items/all/00_base_game/mammoth/mammoth_data.tres")
	temp.value = 115 # 110
	temp = load("res://items/all/00_base_game/mammoth/mammoth_effect_1.tres")
	temp.value = 17  # 20 (Melee Damage)
	temp = load("res://items/all/00_base_game/mammoth/mammoth_effect_2.tres")
	temp.value = 4   # 5 (HP Regen)	
	temp = load("res://items/all/00_base_game/mammoth/mammoth_effect_4.tres")
	temp.value = -5  # -3 (Speed)	

	# Medikit
	temp = load("res://items/all/00_base_game/medikit/medikit_data.tres")
	temp.value = 105 # 95
	temp = load("res://items/all/00_base_game/medikit/medikit_effect_1.tres")
	temp.value = 4   # 10 (HP Regen)
	
	# Night Goggles
	temp = load("res://items/all/00_base_game/night_goggles/night_goggles_data.tres")
	temp.value = 87  # 95
	temp = load("res://items/all/00_base_game/night_goggles/night_goggles_effect_1.tres")
	temp.value = 14  # 15 (Crit Chance)
	temp = load("res://items/all/00_base_game/night_goggles/night_goggles_effect_2.tres")
	temp.value = 80  # 50 (Range)
	temp = load("res://items/all/00_base_game/night_goggles/night_goggles_effect_3.tres")
	temp.key = "stat_speed"
	temp.value = -4  # -3 HP -> -4 Speed

	# Octopus
	temp = load("res://items/all/00_base_game/octopus/octopus_data.tres")
	temp.value = 110 # 105
	
	# Potato
	temp = load("res://items/all/00_base_game/potato/potato_data.tres")
	temp.value = 100 # 95
	
	# Regeneration Potion
	temp = load("res://items/all/00_base_game/potion/potion_effect_2.tres")
	temp.value = 4   # 3 (HP Regen)
	
	# Retro's Hoodie
	temp = load("res://items/all/00_base_game/retromations_hoodie/retromations_hoodie_effect_0.tres")
	temp.value = 3   # 2 (AtkSpd per
	temp.nb_stat_scaled = 2 # 1  per Dodge)
	
	# Ricochet & adjacent changes
	temp = load("res://items/all/00_base_game/ricochet/ricochet_effect_1.tres")
	temp.text_key = "new_effect_bouncing"
	temp = load("res://weapons/ranged/chain_gun/4/chain_gun_4_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/crossbow/1/crossbow_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/crossbow/2/crossbow_stats_2.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/crossbow/3/crossbow_stats_3.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/crossbow/4/crossbow_stats_4.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/double_barrel_shotgun/1/double_barrel_shotgun_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/double_barrel_shotgun/2/double_barrel_shotgun_2_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/double_barrel_shotgun/3/double_barrel_shotgun_3_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/double_barrel_shotgun/4/double_barrel_shotgun_4_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/flamethrower/2/flamethrower_2_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/flamethrower/3/flamethrower_3_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/flamethrower/4/flamethrower_4_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/gatling_laser/4/gatling_laser_4_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/laser_gun/1/laser_gun_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/laser_gun/2/laser_gun_2_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/laser_gun/3/laser_gun_3_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/laser_gun/4/laser_gun_4_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/minigun/3/minigun_3_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/minigun/4/minigun_4_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/obliterator/3/obliterator_3_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/obliterator/4/obliterator_4_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/pistol/1/pistol_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/pistol/2/pistol_2_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/pistol/3/pistol_3_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/pistol/4/pistol_4_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/shredder/1/shredder_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/shredder/2/shredder_2_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/shredder/3/shredder_3_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/shredder/4/shredder_4_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/icicle/1/icicle_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/icicle/2/icicle_2_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/icicle/3/icicle_3_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/icicle/4/icicle_4_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5	
	temp = load("res://weapons/ranged/rail_gun/1/rail_gun_1_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/rail_gun/2/rail_gun_2_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/rail_gun/3/rail_gun_3_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://weapons/ranged/rail_gun/4/rail_gun_4_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	temp = load("res://entities/structures/turret/laser/laser_turret_stats.tres")
	temp.bounce_dmg_reduction = 0.3 # 0.5
	
	# Robot Arm
	temp = load("res://items/all/00_base_game/robot_arm/robot_arm_data.tres")
	temp.value = 92		# 100
	
	# Scapegoat
	temp = load("res://items/all/03_paws_n_claws/scapegoat/scapegoat.tres")
	temp.value = 100	# 110
	
	# Spider
	temp = load("res://items/all/00_base_game/spider/spider_data.tres")
	temp.value = 102	# 110
	temp = load("res://items/all/00_base_game/spider/spider_effect_1.tres")
	temp.value = 8		# 12 (Damage%)
	temp = load("res://items/all/00_base_game/spider/spider_effect_2.tres")
	temp.value = 8		# 6 (Atk Speed for Diff Weapons)	

	# Wolf Helm
	temp = load("res://items/all/00_base_game/wolf_helmet/wolf_helmet_data.tres")
	temp.value = 95		# 90
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/wolf_helm_malus.tres")
	temp.effects.push_back(temp_2)  # -5 Harvesting

	
	
	## WEAPONS ##
	## WEAPONS - MELEE ##
	# Cacti Club
	temp = load("res://weapons/melee/cactus_mace/4/cactus_mace_4_data.tres")
	temp.value = 133			# 149
	
	# Chopper
	temp = load("res://weapons/melee/chopper/1/chopper_stats.tres")
	temp.damage = 7				# 6
	temp = load("res://weapons/melee/chopper/3/chopper_3_stats.tres")
	temp.damage = 17			# 18
	temp = load("res://weapons/melee/chopper/4/chopper_4_data.tres")
	temp.value = 111			# 122
	temp = load("res://weapons/melee/chopper/4/chopper_4_stats.tres")
	temp.damage = 27			# 30
	
	# Circular Saw
	temp = load("res://weapons/melee/circular_saw/2/circular_saw_2_stats.tres")
	temp.crit_chance = 0.1	# 0.05
	temp = load("res://weapons/melee/circular_saw/3/circular_saw_3_stats.tres")
	temp.crit_chance = 0.15	# 0.1
	temp = load("res://weapons/melee/circular_saw/4/circular_saw_4_data.tres")
	temp.value = 151				# 173
	temp = load("res://weapons/melee/circular_saw/4/circular_saw_4_stats.tres")
	temp.crit_chance = 0.25	# 0.2
	
	# Claw
	temp = load("res://weapons/melee/claw/4/claw_4_data.tres")
	temp.value = 100		 # 110
	
	# DEX-troyer
	temp = load("res://weapons/melee/dextroyer/4/dextroyer_4_data.tres")
	temp.value = 285		 # 315

	# Drill
	temp = load("res://weapons/melee/drill/4/drill_4_data.tres")
	temp.value = 240		 # 250
	
	# Excalibur
	temp = load("res://weapons/melee/excalibur/4/excalibur_4_data.tres")
	temp.value = 225		 # 230
	
	# Flaming Brass Knuckles
	temp = load("res://weapons/melee/flaming_knuckles/2/flaming_knuckles_2_stats.tres")
	temp.cooldown = 11   # 10
	temp = load("res://weapons/melee/flaming_knuckles/3/flaming_knuckles_3_stats.tres")
	temp.cooldown = 9    # 8
	temp = load("res://weapons/melee/flaming_knuckles/4/flaming_knuckles_4_data.tres")
	temp.value = 151		 # 173
	temp = load("res://weapons/melee/flaming_knuckles/4/flaming_knuckles_4_stats.tres")
	temp.cooldown = 4    # 2
	
	# Fist
	temp = load("res://weapons/melee/fist/1/fist_stats.tres")
	temp.cooldown = 14		# 13
	temp.damage = 7				# 8
	temp = load("res://weapons/melee/fist/2/fist_2_stats.tres")
	temp.cooldown = 11		# 10
	temp.damage = 14			# 16
	temp = load("res://weapons/melee/fist/3/fist_3_stats.tres")
	temp.cooldown = 9			# 8
	temp.damage = 28			# 32
	temp = load("res://weapons/melee/fist/4/fist_4_data.tres")
	temp.value = 81				# 91
	temp = load("res://weapons/melee/fist/4/fist_4_stats.tres")
	temp.cooldown = 4			# 2
	temp.damage = 56			# 64
	
	# Ghost Axe
	temp = load("res://weapons/melee/ghost_axe/4/ghost_axe_4_data.tres")
	temp.value = 133		 # 149	
	
	# Ghost Flint
	temp = load("res://weapons/melee/ghost_flint/1/ghost_flint_stats.tres")
	temp.damage = 7     	# 6
	temp = load("res://weapons/melee/ghost_flint/4/ghost_flint_4_data.tres")
	temp.value = 95				# 105
	
	# Hammer
	temp = load("res://weapons/melee/hammer/2/hammer_2_stats.tres")
	temp.cooldown = 62		# 65
	temp.max_range = 180	# 175
	temp.knockback = 25		# 30
	temp = load("res://weapons/melee/hammer/3/hammer_3_stats.tres")
	temp.cooldown = 57		# 60
	temp.max_range = 190	# 175
	temp.knockback = 30		# 40
	temp = load("res://weapons/melee/hammer/4/hammer_4_stats.tres")
	temp.cooldown = 52		# 55
	temp.max_range = 200	# 175
	temp.knockback = 40		# 50
	
	# Hand
#	temp = load("res://weapons/melee/hand/1/hand_data.tres")
#	temp.value = 9       # 10
#	temp = load("res://weapons/melee/hand/1/hand_effect_1.tres")
#	temp.value = 2			 # 3
#	temp = load("res://weapons/melee/hand/2/hand_2_data.tres")
#	temp.value = 19      # 22
#	temp = load("res://weapons/melee/hand/2/hand_2_effect_1.tres")
#	temp.value = 5			 # 6
#	temp = load("res://weapons/melee/hand/3/hand_3_data.tres")
#	temp.value = 33     	# 45
#	temp = load("res://weapons/melee/hand/3/hand_3_effect_1.tres")
#	temp.value = 10				# 9
	temp = load("res://weapons/melee/hand/4/hand_4_data.tres")
	temp.value = 81     	# 91
#	temp.value = 60     	# 91
#	temp = load("res://weapons/melee/hand/4/hand_4_effect_1.tres")
#	temp.value = 20				# 18
	
	# Hatchet
#	temp = load("res://weapons/melee/hatchet/1/hatchet_stats.tres")
#	temp.max_range = 135				# 125
#	temp.recoil = 20						# 25
#	temp.recoil_duration = 0.05	# 0.1
#	temp = load("res://weapons/melee/hatchet/2/hatchet_2_stats.tres")
#	temp.max_range = 135				# 125
#	temp.recoil = 20						# 25
#	temp.recoil_duration = 0.05	# 0.1
#	temp = load("res://weapons/melee/hatchet/3/hatchet_3_stats.tres")
#	temp.max_range = 135				# 125
#	temp.recoil = 20						# 25
#	temp.recoil_duration = 0.05	# 0.1
	temp = load("res://weapons/melee/hatchet/4/hatchet_4_data.tres")
	temp.value = 81							# 91
#	temp.value = 111						# 122
#	temp = load("res://weapons/melee/hatchet/4/hatchet_4_stats.tres")
#	temp.max_range = 135				# 125
#	temp.recoil = 20						# 25
#	temp.recoil_duration = 0.05	# 0.1
	
	# Jousting Lance
	temp = load("res://weapons/melee/jousting_lance/1/jousting_lance_effect_1.tres")
	temp.value = 1				# 2
	temp = load("res://weapons/melee/jousting_lance/2/jousting_lance_2_effect_1.tres")
	temp.value = 2				# 3
	temp = load("res://weapons/melee/jousting_lance/3/jousting_lance_3_data.tres")
	temp.value = 71				# 72
	temp = load("res://weapons/melee/jousting_lance/4/jousting_lance_4_data.tres")
	temp.value = 128			# 132
	
	# Knife
	temp = load("res://weapons/melee/knife/4/knife_4_data.tres")
	temp.value = 81		 # 91
	#temp.value = 111		 # 122

	# Lightning Shiv
	temp = load("res://weapons/melee/lightning_shiv/1/lightning_shiv_stats.tres")
	temp.cooldown = 28      # 27
	temp = load("res://weapons/melee/lightning_shiv/2/lightning_shiv_2_stats.tres")
	temp.cooldown = 24      # 22
	temp = load("res://weapons/melee/lightning_shiv/3/lightning_shiv_3_data.tres")
	temp.value = 68					# 66
	temp = load("res://weapons/melee/lightning_shiv/3/lightning_shiv_3_stats.tres")
	temp.cooldown = 20      # 18
	temp = load("res://weapons/melee/lightning_shiv/4/lightning_shiv_4_data.tres")
	temp.value = 125				# 142
	temp = load("res://weapons/melee/lightning_shiv/4/lightning_shiv_4_stats.tres")
	temp.cooldown = 15      # 13
	temp = load("res://weapons/melee/lightning_shiv/1/lightning_shiv_effect_1.tres")
	temp.key = "NEW_EFFECT_LIGHTNING_ON_HIT"
	temp = load("res://weapons/melee/lightning_shiv/2/lightning_shiv_2_effect_1.tres")
	temp.key = "NEW_EFFECT_LIGHTNING_ON_HIT"
	temp = load("res://weapons/melee/lightning_shiv/3/lightning_shiv_3_effect_1.tres")
	temp.key = "NEW_EFFECT_LIGHTNING_ON_HIT"
	temp = load("res://weapons/melee/lightning_shiv/4/lightning_shiv_4_effect_1.tres")
	temp.key = "NEW_EFFECT_LIGHTNING_ON_HIT"
	
	# Plank
	temp = load("res://weapons/melee/plank/1/plank_exploding_effect.tres")
#	temp.scale = 0.8 			# 0.75
	temp.key = "new_effect_explode_melee"
	temp = load("res://weapons/melee/plank/2/plank_2_exploding_effect.tres")
#	temp.scale = 0.9  		# 0.75
	temp.key = "new_effect_explode_melee"
	temp = load("res://weapons/melee/plank/3/plank_3_exploding_effect.tres")
#	temp.scale = 1.0 			# 0.75
	temp.key = "new_effect_explode_melee"
	temp = load("res://weapons/melee/plank/4/plank_4_data.tres")
	temp.value = 111			# 122	
	temp = load("res://weapons/melee/plank/4/plank_4_exploding_effect.tres")
#	temp.scale = 1.1			# 0.75
	temp.key = "new_effect_explode_melee"
	
	# Plasma Sledge
	temp = load("res://weapons/melee/plasma_sledgehammer/3/plasma_sledgehammer_3_data.tres")
	temp.value = 122			# 136
	temp = load("res://weapons/melee/plasma_sledgehammer/3/plasma_sledgehammer_3_effect.tres")
	temp.scale = 1.2    	# 1.0
	temp.chance = 0.33  	# 0.25
	temp.key = "new_effect_explode_melee"
	temp = load("res://weapons/melee/plasma_sledgehammer/3/plasma_sledgehammer_3_stats.tres")
	temp.knockback_piercing = 0.1		# 0
	temp.knockback = 25		# 30
	temp.max_range = 190	# 175
	temp.cooldown = 55		# 58
	temp = load("res://weapons/melee/plasma_sledgehammer/4/plasma_sledgehammer_4_data.tres")
	temp.value = 218			# 272
	temp = load("res://weapons/melee/plasma_sledgehammer/4/plasma_sledgehammer_4_effect.tres")
	temp.scale = 1.4    	# 1.25
	temp.key = "new_effect_explode_melee"
	temp = load("res://weapons/melee/plasma_sledgehammer/4/plasma_sledgehammer_4_stats.tres")
	temp.knockback_piercing = 0.1		# 0
	temp.knockback = 25		# 30
	temp.max_range = 200	# 175
	temp.cooldown = 51		# 54
	
	# Power Fist
	temp = load("res://weapons/melee/power_fist/3/power_fist_3_exploding_effect.tres")
	temp.key = "new_effect_explode_melee"
	temp = load("res://weapons/melee/power_fist/4/power_fist_4_data.tres")
	temp.value = 198			# 221
	temp = load("res://weapons/melee/power_fist/4/power_fist_4_exploding_effect.tres")
	temp.key = "new_effect_explode_melee"
	
	# Pruner
	temp = load("res://weapons/melee/pruner/4/pruner_4_data.tres")
	temp.value = 93				# 95
	temp = load("res://weapons/melee/pruner/2/pruner_2_effect_1.tres")
	temp.text_key = "new_effect_garden"
	temp = load("res://weapons/melee/pruner/3/pruner_3_effect_1.tres")
	temp.text_key = "new_effect_garden"
	temp = load("res://weapons/melee/pruner/4/pruner_4_effect_1.tres")
	temp.text_key = "new_effect_garden"
	
	# Quarterstaff
	temp = load("res://weapons/melee/fighting_stick/4/fighting_stick_4_data.tres")
	temp.value = 111			# 122
	
	# Rock
	temp = load("res://weapons/melee/rock/4/rock_4_data.tres")
	temp.value = 81				# 91	
	
	# Scissors
	temp = load("res://weapons/melee/scissors/2/scissors_2_stats.tres")
	temp.crit_chance = 0.15	# 0.12
	temp = load("res://weapons/melee/scissors/3/scissors_3_stats.tres")
	temp.cooldown = 22		# 23
	temp.crit_chance = 0.2	# 0.15
	temp = load("res://weapons/melee/scissors/4/scissors_4_data.tres")
	temp.value = 111			# 122
	temp = load("res://weapons/melee/scissors/4/scissors_4_stats.tres")
	temp.cooldown = 16		# 18
	temp.crit_chance = 0.25	# 0.2
	
	# Screwdriver
	temp = load("res://weapons/melee/screwdriver/4/screwdriver_4_data.tres")
	temp.value = 81					# 91
	temp = load("res://weapons/melee/screwdriver/4/screwdriver_4_effect.tres")
	temp.spawn_cooldown = 4 # 3 (Landmine spawn rate)
	
	# Scythe
	temp = load("res://weapons/melee/scythe/4/scythe_4_data.tres")
	temp.value = 265				# 285
	temp = load("res://weapons/melee/scythe/4/scythe_effect_2.tres")
	temp.text_key = "new_effect_on_hit"
	
	# Sharp Tooth
	temp = load("res://weapons/melee/sharp_tooth/1/sharp_tooth_data.tres")
	temp_2 = load("res://items/sets/precise/precise_set_data.tres")
	temp.sets.erase(temp_2)
	temp = load("res://weapons/melee/sharp_tooth/1/sharp_tooth_effect_0.tres")
	temp.nb_stat_scaled = 20	# 25
	temp = load("res://weapons/melee/sharp_tooth/1/sharp_tooth_stats.tres")
	temp.scaling_stats = [ [ "stat_melee_damage", 0.6 ], [ "stat_lifesteal", 0.6 ] ]	# 0.5, 0.5
	temp.cooldown = 33				# 35
	
	temp = load("res://weapons/melee/sharp_tooth/2/sharp_tooth_2_data.tres")
	temp_2 = load("res://items/sets/precise/precise_set_data.tres")
	temp.sets.erase(temp_2)
	temp = load("res://weapons/melee/sharp_tooth/2/sharp_tooth_2_effect_0.tres")
	temp.nb_stat_scaled = 17	# 20
	temp = load("res://weapons/melee/sharp_tooth/2/sharp_tooth_2_stats.tres")
	temp.scaling_stats = [ [ "stat_melee_damage", 0.6 ], [ "stat_lifesteal", 0.7 ] ]	# 0.5, 0.65
	temp.cooldown = 28				# 30
	
	temp = load("res://weapons/melee/sharp_tooth/3/sharp_tooth_3_data.tres")
	temp_2 = load("res://items/sets/precise/precise_set_data.tres")
	temp.sets.erase(temp_2)
	temp = load("res://weapons/melee/sharp_tooth/3/sharp_tooth_3_effect_0.tres")
	temp.nb_stat_scaled = 14	# 15
	temp = load("res://weapons/melee/sharp_tooth/3/sharp_tooth_3_stats.tres")
	temp.scaling_stats = [ [ "stat_melee_damage", 0.6 ], [ "stat_lifesteal", 0.8 ] ]	# 0.5, 0.8
	temp.cooldown = 23				# 25
	
	temp = load("res://weapons/melee/sharp_tooth/4/sharp_tooth_4_data.tres")
	temp.value = 95			 # 105
	temp_2 = load("res://items/sets/precise/precise_set_data.tres")
	temp.sets.erase(temp_2)
	temp = load("res://weapons/melee/sharp_tooth/4/sharp_tooth_4_stats.tres")
	temp.scaling_stats = [ [ "stat_melee_damage", 0.6 ], [ "stat_lifesteal", 1.0 ] ]	# 0.5, 1.0
	temp.cooldown = 18				# 20
	
	
	# Spear
	temp = load("res://weapons/melee/spear/1/spear_stats.tres")
	temp.max_range = 325 # 350
	temp.cooldown = 52   # 45
	temp = load("res://weapons/melee/spear/2/spear_2_stats.tres")
	temp.max_range = 350 # 375
	temp.cooldown = 42   # 36
	temp = load("res://weapons/melee/spear/3/spear_3_stats.tres")
	temp.max_range = 375 # 400
	temp.cooldown = 33   # 27
	temp = load("res://weapons/melee/spear/4/spear_4_data.tres")
	temp.value = 133		 # 149
	temp = load("res://weapons/melee/spear/4/spear_4_stats.tres")
	temp.max_range = 450 # 500
	temp.cooldown = 24   # 18
	
	# Spiky Shield
	temp = load("res://weapons/melee/spiky_shield/1/spiky_shield_data.tres")
	temp.value = 17				# 15
	temp = load("res://weapons/melee/spiky_shield/1/spiky_shield_stats.tres")
	temp.scaling_stats = [ [ "stat_armor", 0.75 ] ]		# 1.0
	temp = load("res://weapons/melee/spiky_shield/2/spiky_shield_2_data.tres")
	temp.value = 34				# 31
	temp = load("res://weapons/melee/spiky_shield/2/spiky_shield_2_stats.tres")
	temp.scaling_stats = [ [ "stat_armor", 1.0 ] ]		# 1.25
	temp = load("res://weapons/melee/spiky_shield/3/spiky_shield_3_data.tres")
	temp.value = 66				# 61
	temp = load("res://weapons/melee/spiky_shield/3/spiky_shield_3_stats.tres")
	temp.scaling_stats = [ [ "stat_armor", 1.25 ] ]		# 1.5
	temp = load("res://weapons/melee/spiky_shield/4/spiky_shield_4_data.tres")
	temp.value = 120			# 122
	temp = load("res://weapons/melee/spiky_shield/4/spiky_shield_4_stats.tres")
	temp.scaling_stats = [ [ "stat_armor", 1.5 ] ]		# 2.0
	
	# Stick
	temp = load("res://weapons/melee/stick/1/stick_stats.tres")
	temp.damage = 7				# 8
	temp = load("res://weapons/melee/stick/2/stick_2_stats.tres")
	temp.damage = 8				# 9
	temp = load("res://weapons/melee/stick/4/stick_4_data.tres")
	temp.value = 81				# 91
	
	temp = load("res://weapons/melee/stick/4/stick_4_stats.tres")
	temp.damage = 17			# 12
	temp = load("res://weapons/melee/stick/4/stick_4_effect_1.tres")
	temp.value = 9				# 10
	
	# Sword
	temp = load("res://weapons/melee/sword/4/sword_4_data.tres")
	temp.value = 168		 # 190
	temp = load("res://weapons/melee/sword/4/sword_4_stats.tres")
	temp.cooldown = 18	 # 22
	
	# Thief Dagger
	temp = load("res://weapons/melee/dagger/1/dagger_stats.tres")
	temp.knockback = 0			# 2
#	temp.damage = 5					# 6
	temp = load("res://weapons/melee/dagger/2/dagger_2_stats.tres")
	temp.knockback = 0			# 2
#	temp.damage = 10				# 12
	temp = load("res://weapons/melee/dagger/3/dagger_3_stats.tres")
	temp.knockback = 0			# 2
#	temp.damage = 16				# 18
	temp = load("res://weapons/melee/dagger/4/dagger_4_data.tres")
	temp.value = 95					# 105
	temp = load("res://weapons/melee/dagger/4/dagger_4_stats.tres")
	temp.knockback = 0			# 2
	temp.crit_chance = 0.35	# 0.4
#	temp.damage = 26				# 30
	
	# Thunder Sword
	temp = load("res://weapons/melee/thunder_sword/4/thunder_sword_4_data.tres")
	temp.value = 209		 # 238
	
	# Torch
	temp = load("res://weapons/melee/torch/4/torch_4_data.tres")
	temp.value = 81			 # 91
	
	# Vorpal Sword
	temp = load("res://weapons/melee/vorpal_sword/4/vorpal_sword_4_data.tres")
	temp.value = 180		 # 200
	
	# Wrench
	temp = load("res://weapons/melee/wrench/4/wrench_4_data.tres")
	temp.value = 133		 # 149
	
	
	## WEAPONS - RANGED ##
	# Chain-gun
	temp = load("res://weapons/ranged/chain_gun/4/chain_gun_4_data.tres")
	temp.value = 265  		 # 300
	temp = load("res://weapons/ranged/chain_gun/4/chain_gun_4_stats.tres")
	temp.accuracy = 0.65	 # 0.8
	temp.additional_cooldown_multiplier = 104.0 # 60.0
	
	# Crossbow
#	temp = load("res://weapons/ranged/crossbow/1/crossbow_stats.tres")
#	temp.max_range = 325   # 350
#	temp.cooldown = 47     # 50
#	temp.scaling_stats = [ [ "stat_ranged_damage", 0.5 ], [ "stat_range", 0.09 ] ]
	temp = load("res://weapons/ranged/crossbow/2/crossbow_data_2.tres")
	temp.value = 32	  		 # 34
#	temp = load("res://weapons/ranged/crossbow/2/crossbow_stats_2.tres")
#	temp.max_range = 325   # 350
	# (Cooldown 50)
	# (Scaling 10%)
	temp = load("res://weapons/ranged/crossbow/3/crossbow_data_3.tres")
	temp.value = 61	  		 # 62
#	temp = load("res://weapons/ranged/crossbow/3/crossbow_stats_3.tres")
#	temp.max_range = 325   # 350
#	temp.cooldown = 52     # 50
#	temp.scaling_stats = [ [ "stat_ranged_damage", 0.5 ], [ "stat_range", 0.11 ] ]
	temp = load("res://weapons/ranged/crossbow/4/crossbow_data_4.tres")
	temp.value = 107  		 # 132
#	temp = load("res://weapons/ranged/crossbow/4/crossbow_stats_4.tres")
#	temp.max_range = 325   # 350
#	temp.cooldown = 54     # 50
#	temp.scaling_stats = [ [ "stat_ranged_damage", 0.5 ], [ "stat_range", 0.12 ] ]
	
	# Double-barrel Shotgun
	temp = load("res://weapons/ranged/double_barrel_shotgun/1/double_barrel_shotgun_stats.tres")
	temp.sound_db_mod = -17	# -15
	temp = load("res://weapons/ranged/double_barrel_shotgun/2/double_barrel_shotgun_2_stats.tres")
	temp.accuracy = 0.9			# 0.95
	temp.sound_db_mod = -17	# -15
	temp = load("res://weapons/ranged/double_barrel_shotgun/3/double_barrel_shotgun_3_stats.tres")
	temp.accuracy = 0.9			# 1.0
	temp.sound_db_mod = -17	# -15
	temp = load("res://weapons/ranged/double_barrel_shotgun/4/double_barrel_shotgun_4_data.tres")
	temp.value = 133				# 149
	temp = load("res://weapons/ranged/double_barrel_shotgun/4/double_barrel_shotgun_4_stats.tres")
	temp.accuracy = 0.9			# 1.0
	temp.sound_db_mod = -17	# -15
	
	# Fireball
	temp = load("res://weapons/ranged/fireball/fireball_effect.tres")
	temp.key = "new_effect_explode"
	temp.effect_sign = 0
	temp = load("res://weapons/ranged/fireball/3/fireball_3_data.tres")
	temp.value = 68					# 66
	temp = load("res://weapons/ranged/fireball/4/fireball_4_data.tres")
	temp.value = 125				# 140
	
	# Flamethrower
	temp = load("res://weapons/ranged/flamethrower/4/flamethrower_4_data.tres")
	temp.value = 185				#	207
	
	# Gatling Laser
	temp = load("res://weapons/ranged/gatling_laser/4/gatling_laser_4_data.tres")
	temp.value = 260				#	290
	
	# Ghost Scepter
	temp = load("res://weapons/ranged/ghost_scepter/4/ghost_scepter_4_data.tres")
	temp.value = 111				#	122
	
	# Icicle
	temp = load("res://weapons/ranged/icicle/1/icicle_stats.tres")
	temp.cooldown = 51			# 50
	temp.max_range = 350		# 400
	temp.knockback = 3			# 5
	temp = load("res://weapons/ranged/icicle/2/icicle_2_stats.tres")
	temp.cooldown = 46			# 45
	temp.max_range = 350		# 400
	temp.knockback = 3			# 5
	temp = load("res://weapons/ranged/icicle/3/icicle_3_stats.tres")
	temp.cooldown = 41			# 40
	temp.max_range = 350		# 400
	temp.knockback = 3			# 5
	temp = load("res://weapons/ranged/icicle/4/icicle_4_stats.tres")
	temp.cooldown = 31			# 30
	temp.max_range = 350		# 400
	temp.knockback = 3			# 5
	temp = load("res://weapons/ranged/icicle/3/icicle_3_data.tres")
	temp.value = 68					# 66
	temp = load("res://weapons/ranged/icicle/4/icicle_4_data.tres")
	temp.value = 125				# 140
	
	# Laser Gun
	temp = load("res://weapons/ranged/laser_gun/1/laser_gun_stats.tres")
	temp.cooldown = 93			# 95
	temp = load("res://weapons/ranged/laser_gun/2/laser_gun_2_stats.tres")
	temp.scaling_stats = [ [ "stat_ranged_damage", 5.0 ] ]	# 4.5
	temp = load("res://weapons/ranged/laser_gun/3/laser_gun_3_stats.tres")
	temp.scaling_stats = [ [ "stat_ranged_damage", 6.0 ] ]	# 5.0
	temp = load("res://weapons/ranged/laser_gun/4/laser_gun_4_stats.tres")
	temp.scaling_stats = [ [ "stat_ranged_damage", 7.0 ] ]	# 6.0
	temp = load("res://weapons/ranged/laser_gun/4/laser_gun_4_data.tres")
	temp.value = 111				#	122
	
	# Medical Gun
	temp = load("res://weapons/ranged/medical_gun/1/medical_gun_stats.tres")
	temp.accuracy = 1.0			# 0.9
	temp = load("res://weapons/ranged/medical_gun/2/medical_gun_2_stats.tres")
	temp.accuracy = 1.0			# 0.9
	temp = load("res://weapons/ranged/medical_gun/3/medical_gun_3_stats.tres")
	temp.accuracy = 1.0			# 0.9
	temp = load("res://weapons/ranged/medical_gun/4/medical_gun_4_data.tres")
	temp.value = 111				# 122

	# Minigun
#	temp = load("res://weapons/ranged/minigun/3/minigun_3_data.tres")
#	temp.value = 108				# 127
#	temp = load("res://weapons/ranged/minigun/3/minigun_3_stats.tres")
#	temp.accuracy = 0.8			# 0.85
#	temp.damage = 2					# 1
#	temp.knockback_piercing = 0.25	# 0
	temp = load("res://weapons/ranged/minigun/4/minigun_4_data.tres")
	temp.value = 225				# 255
#	temp = load("res://weapons/ranged/minigun/4/minigun_4_stats.tres")
#	temp.damage = 4					# 3
#	temp.knockback_piercing = 0.35	# 0
	
	# Nuclear Launcher
	temp = load("res://weapons/ranged/nuclear_launcher/3/nuclear_launcher_3_stats.tres")
	temp.scaling_stats = [ [ "stat_ranged_damage", 1.25 ], [ "stat_elemental_damage", 1.5 ] ] # 1.0/1.0
	temp.cooldown = 115  # 110
	temp.damage = 50		 # 60
	temp.max_range = 650 # 800
	temp = load("res://weapons/ranged/nuclear_launcher/3/nuclear_launcher_3_effect.tres")
	temp.key = "new_effect_explode"
	temp.effect_sign = 0
	temp = load("res://weapons/ranged/nuclear_launcher/4/nuclear_launcher_4_data.tres")
	temp.value = 251		 # 289
	temp = load("res://weapons/ranged/nuclear_launcher/4/nuclear_launcher_4_stats.tres")
	temp.scaling_stats = [ [ "stat_ranged_damage", 1.25 ], [ "stat_elemental_damage", 1.5 ] ] # 1.0/1.0
	temp.cooldown = 115  # 110
	temp.damage = 100    # 120
	temp.max_range = 650 # 800	
	temp = load("res://weapons/ranged/nuclear_launcher/4/nuclear_launcher_4_effect.tres")
	temp.key = "new_effect_explode"
	temp.effect_sign = 0
	
	# Obliterator
	temp = load("res://weapons/ranged/obliterator/3/obliterator_3_data.tres")
	temp.value = 122  			# 127
	temp = load("res://weapons/ranged/obliterator/3/obliterator_3_stats.tres")
	temp.projectile_scene = load("res://mods-unpacked/DarkTwinge-BalanceMod/weapons/obliterator_bullet.tscn")
	temp.max_range = 700		# 800
	temp = load("res://weapons/ranged/obliterator/4/obliterator_4_data.tres")
	temp.value = 218  			# 255	
	temp = load("res://weapons/ranged/obliterator/4/obliterator_4_stats.tres")
	temp.projectile_scene = load("res://mods-unpacked/DarkTwinge-BalanceMod/weapons/obliterator_bullet.tscn")
	
	# Particle Accelerator
	temp = load("res://weapons/ranged/particle_accelerator/3/particle_accelerator_3_data.tres")
	temp.value = 130				# 144
	temp = load("res://weapons/ranged/particle_accelerator/4/particle_accelerator_4_data.tres")
	temp.value = 232				# 289
	
	# Pistol
	temp = load("res://weapons/ranged/pistol/4/pistol_4_data.tres")
	temp.value = 81					# 91
	
	# Potato Thrower
	temp = load("res://weapons/ranged/potato_thrower/2/potato_thrower_2_data.tres")
	temp.value = 33					# 36
	temp_2 = load("res://items/sets/blunt/blunt_set_data.tres")
	temp.sets.push_back(temp_2)
	temp = load("res://weapons/ranged/potato_thrower/2/potato_thrower_2_stats.tres")
	temp.accuracy = 1.0			# 0.9
	temp = load("res://weapons/ranged/potato_thrower/3/potato_thrower_3_data.tres")
	temp.value = 64					# 69
	temp_2 = load("res://items/sets/blunt/blunt_set_data.tres")
	temp.sets.push_back(temp_2)
	temp = load("res://weapons/ranged/potato_thrower/3/potato_thrower_3_stats.tres")
	temp.accuracy = 1.0			# 0.9
	temp = load("res://weapons/ranged/potato_thrower/4/potato_thrower_4_data.tres")
	temp.value = 114				# 139
	temp_2 = load("res://items/sets/blunt/blunt_set_data.tres")
	temp.sets.push_back(temp_2)
	temp = load("res://weapons/ranged/potato_thrower/4/potato_thrower_4_stats.tres")
	temp.accuracy = 1.0			# 0.9
	
	# Railgun
	temp = load("res://weapons/ranged/rail_gun/1/rail_gun_1_stats.tres")
	temp.scaling_stats = [ [ "stat_ranged_damage", 1.0 ], [ "stat_dodge", 0.25 ] ]		# 0.8, 0.3
	temp = load("res://weapons/ranged/rail_gun/2/rail_gun_2_stats.tres")
	temp.scaling_stats = [ [ "stat_ranged_damage", 1.0 ], [ "stat_dodge", 0.3 ] ]			# 0.8, 0.35
	temp = load("res://weapons/ranged/rail_gun/3/rail_gun_3_data.tres")
	temp.value = 76					# 80
	temp = load("res://weapons/ranged/rail_gun/3/rail_gun_3_stats.tres")
	temp.scaling_stats = [ [ "stat_ranged_damage", 1.0 ], [ "stat_dodge", 0.35 ] ]		# 0.9, 0.4
	temp = load("res://weapons/ranged/rail_gun/4/rail_gun_4_data.tres")
	temp.value = 139				# 160
	temp = load("res://weapons/ranged/rail_gun/4/rail_gun_4_stats.tres")
	temp.scaling_stats = [ [ "stat_ranged_damage", 1.0 ], [ "stat_dodge", 0.4 ] ]			# 1.0, 0.45
	
	# Revolver
	temp = load("res://weapons/ranged/revolver/1/revolver_data.tres")
	temp.value = 18					# 20
	temp = load("res://weapons/ranged/revolver/1/revolver_stats.tres")
	temp.additional_cooldown_multiplier = 9.0	# 8.0
	temp.max_range = 425		# 450
	temp = load("res://weapons/ranged/revolver/2/revolver_2_data.tres")
	temp.value = 36					# 34
	temp = load("res://weapons/ranged/revolver/2/revolver_2_stats.tres")
	temp.additional_cooldown_multiplier = 9.0	# 8.0
	temp.max_range = 425		# 450
	temp = load("res://weapons/ranged/revolver/3/revolver_3_data.tres")
	temp.value = 68					# 70
	temp = load("res://weapons/ranged/revolver/3/revolver_3_stats.tres")
	temp.additional_cooldown_multiplier = 9.0	# 8.0
	temp.max_range = 425		# 450
	temp = load("res://weapons/ranged/revolver/4/revolver_4_data.tres")
	temp.value = 125				# 130
	temp = load("res://weapons/ranged/revolver/4/revolver_4_stats.tres")
	temp.additional_cooldown_multiplier = 9.0	# 8.0
	temp.max_range = 425		# 450

	# Rocket Launcher
	temp = load("res://weapons/ranged/rocket_launcher/2/rocket_launcher_2_stats.tres")
	temp.accuracy = 0.9			# 0.8
	temp = load("res://weapons/ranged/rocket_launcher/3/rocket_launcher_3_stats.tres")
	temp.max_range = 500		# 550
	temp = load("res://weapons/ranged/rocket_launcher/4/rocket_launcher_4_data.tres")
	temp.value = 185				# 207
	temp = load("res://weapons/ranged/rocket_launcher/4/rocket_launcher_4_stats.tres")
	temp.max_range = 500		# 600
	temp.accuracy = 0.9			# 1.0
	temp = load("res://weapons/ranged/rocket_launcher/rocket_launcher_effect.tres")
	temp.key = "new_effect_explode"
	temp.effect_sign = 0
	
	# Shredder
	temp = load("res://weapons/ranged/shredder/1/shredder_effect.tres")
	temp.key = "new_effect_explode_custom"	
	temp = load("res://weapons/ranged/shredder/2/shredder_2_effect.tres")
	temp.key = "new_effect_explode_custom"	
	temp = load("res://weapons/ranged/shredder/3/shredder_3_effect.tres")
	temp.key = "new_effect_explode_custom"	
	temp = load("res://weapons/ranged/shredder/4/shredder_4_data.tres")
	temp.value = 111				# 122
	temp = load("res://weapons/ranged/shredder/4/shredder_4_effect.tres")
	temp.key = "new_effect_explode"	
	temp = load("res://weapons/ranged/shredder/1/shredder_stats.tres")
	temp.sound_db_mod = -10	# -8
	temp = load("res://weapons/ranged/shredder/2/shredder_2_stats.tres")
	temp.sound_db_mod = -10	# -8
	temp = load("res://weapons/ranged/shredder/3/shredder_3_stats.tres")
	temp.sound_db_mod = -10	# -8
	temp = load("res://weapons/ranged/shredder/4/shredder_4_stats.tres")
	temp.sound_db_mod = -10	# -8
	
	# Shuriken
	temp = load("res://weapons/ranged/shuriken/4/shuriken_4_data.tres")
	temp.value = 95					# 105
	
	# Slingshot
	temp = load("res://weapons/ranged/slingshot/4/slingshot_4_data.tres")
	temp.value = 111				# 122
	
	# SMG
	temp = load("res://weapons/ranged/smg/1/smg_stats.tres")
#	temp.cooldown = 5				# 4
	temp.sound_db_mod = -11	# -10
	temp = load("res://weapons/ranged/smg/2/smg_2_stats.tres")
#	temp.cooldown = 5				# 4
	temp.accuracy = 0.74		# 0.75
	temp.sound_db_mod = -11	# -10
	temp = load("res://weapons/ranged/smg/3/smg_3_stats.tres")
#	temp.cooldown = 5				# 4
	temp.accuracy = 0.77		# 0.80
	temp.sound_db_mod = -11	# -10
	temp = load("res://weapons/ranged/smg/4/smg_4_data.tres")
	temp.value = 133				# 149
	temp = load("res://weapons/ranged/smg/4/smg_4_stats.tres")
#	temp.cooldown = 4				# 3	
	temp.accuracy = 0.80		# 0.85
	temp.sound_db_mod = -11	# -10
	
	# Sniper Gun
	temp = load("res://weapons/ranged/sniper_gun/3/sniper_gun_3_data.tres")
	temp.value = 108				# 115
	temp = load("res://weapons/ranged/sniper_gun/3/sniper_gun_3_stats.tres")
	temp.max_range = 600		# 800
	temp.scaling_stats = [ [ "stat_ranged_damage", 2.5 ], [ "stat_range", 0.2 ] ]  # 1.0 / 0.2
	temp = load("res://weapons/ranged/sniper_gun/4/sniper_gun_4_data.tres")
	temp.value = 191				# 245
	temp = load("res://weapons/ranged/sniper_gun/4/sniper_gun_4_stats.tres")
	temp.max_range = 700		# 1000
	temp.crit_chance = 0.25	# 0.2
	temp.scaling_stats = [ [ "stat_ranged_damage", 3.5 ], [ "stat_range", 0.3 ] ]  # 1.0 / 0.3
	temp = load("res://weapons/ranged/sniper_gun/4/sniper_gun_4_proj_stats.tres")
	temp.crit_chance = 0.25	# 0.2
	
	
	# Taser
	temp = load("res://weapons/ranged/taser/4/taser_4_data.tres")
	temp.value = 111				# 122
	
	# Wand
#	temp = load("res://weapons/ranged/wand/1/wand_stats.tres")
#	temp.cooldown = 38			# 40
#	temp = load("res://weapons/ranged/wand/2/wand_2_stats.tres")
#	temp.cooldown = 34			# 35	
#	temp = load("res://weapons/ranged/wand/3/wand_3_stats.tres")
#	temp.cooldown = 29			# 30
	temp = load("res://weapons/ranged/wand/4/wand_4_data.tres")
	temp.value = 81					# 91
#	temp.value = 95					# 105
	
	
	## SET BONUSES ##
	temp = load("res://items/sets/primitive/2/set_2_effect_1.tres")
	temp.value = 2  # 3 (Max HP)
	temp = load("res://items/sets/primitive/3/set_3_effect_1.tres")
	temp.value = 4  # 6 (Max HP)
	temp = load("res://items/sets/primitive/4/set_4_effect_1.tres")
	temp.value = 6  # 9 (Max HP)
	temp = load("res://items/sets/primitive/5/set_5_effect_1.tres")
	temp.value = 8  # 12 (Max HP)
	temp = load("res://items/sets/primitive/6/set_6_effect_1.tres")
	temp.value = 10 # 15 (Max HP)

	temp = load("res://items/sets/gun/2/set_2_effect_1.tres")
	temp.key = "stat_attack_speed"
	temp.value = 2  # 10 (Range->AtkSpd)
	temp = load("res://items/sets/gun/3/set_3_effect_1.tres")
	temp.key = "stat_attack_speed"
	temp.value = 4  # 20 (Range->AtkSpd)	
	temp = load("res://items/sets/gun/4/set_4_effect_1.tres")
	temp.key = "stat_attack_speed"
	temp.value = 6  # 30 (Range->AtkSpd)
	temp = load("res://items/sets/gun/5/set_5_effect_1.tres")
	temp.key = "stat_attack_speed"
	temp.value = 8  # 40 (Range->AtkSpd)
	temp = load("res://items/sets/gun/6/set_6_effect_1.tres")
	temp.key = "stat_attack_speed"
	temp.value = 10 # 50 (Range->AtkSpd)
	
	temp = load("res://items/sets/blunt/2/set_2_effect_2.tres")
	temp.value = -1  # -2 (Speed)
	temp = load("res://items/sets/blunt/3/set_3_effect_3.tres")
	temp.value = -2  # -4 (Speed)
	temp = load("res://items/sets/blunt/4/set_4_effect_3.tres")
	temp.value = -3  # -6 (Speed)
	temp = load("res://items/sets/blunt/5/set_5_effect_3.tres")
	temp.value = -4  # -8 (Speed)
	temp = load("res://items/sets/blunt/6/set_6_effect_3.tres")
	temp.value = -5  # -10 (Speed)



	## LEVEL-UPS ##
	# HP Regen
	temp = load("res://items/upgrades/health_regeneration/4/health_regeneration_4_effect.tres")
	temp.value = 6  # 5
	
	# Engineering
	temp = load("res://items/upgrades/engineering/4/engineering_4_effect.tres")
	temp.value = 6  # 5
	
	# Crit Chance
	temp = load("res://items/upgrades/crit_chance/4/crit_chance_4_effect.tres")
	temp.value = 10 # 9

	# Harvesting
	temp = load("res://items/upgrades/harvesting/1/harvesting_effect.tres")
	temp.value = 4  # 5
	temp = load("res://items/upgrades/harvesting/3/harvesting_3_effect.tres")
	temp.value = 11 # 10
	temp = load("res://items/upgrades/harvesting/4/harvesting_4_effect.tres")
	temp.value = 15 # 12
	
	# Luck
	temp = load("res://items/upgrades/luck/2/luck_2_effect.tres")
	temp.value = 11 # 10	
	temp = load("res://items/upgrades/luck/3/luck_3_effect.tres")
	temp.value = 18 # 15	
	temp = load("res://items/upgrades/luck/4/luck_4_effect.tres")
	temp.value = 26 # 20
	
	# Range
	temp = load("res://items/upgrades/range/1/range_effect.tres")
	temp.value = 20 # 15
	temp = load("res://items/upgrades/range/2/range_2_effect.tres")
	temp.value = 35 # 30
	temp = load("res://items/upgrades/range/3/range_3_effect.tres")
	temp.value = 50 # 45	
	temp = load("res://items/upgrades/range/4/range_4_effect.tres")
	temp.value = 70 # 60
	
	# Lifesteal
	temp = load("res://items/upgrades/lifesteal/4/lifesteal_4_effect.tres")
	temp.value = 5	# 4
	
	# Dodge
	temp = load("res://items/upgrades/dodge/1/dodge_effect.tres")
	temp.value = 4	# 3	
	

	## CHARACTERS ##
	# Artificer
	temp = load("res://items/characters/artificer/artificer_data.tres")
	temp.banned_items.push_back("item_baby_elephant")
	temp.banned_items.push_back("item_cyberball")
	
	# Baby
	temp = load("res://items/characters/baby/baby_data.tres")
	temp.wanted_tags = [  ]	# Had XP Gain
	temp = load("res://items/characters/baby/effects/baby_effect_0a.tres")
	temp.value = 15		# 12 (Harvesting)
	temp = load("res://items/characters/baby/effects/baby_effect_4.tres")
	temp.value = 120	# 130
	
	# Beast Master
	temp = load("res://items/characters/beast_master/beast_master_data.tres")
	temp.banned_item_groups.push_back("range_and_attack_speed")
	temp.banned_item_groups.push_back("attack_speed")
	temp.banned_items.push_back("item_spider")
	temp.banned_items.push_back("item_seashell")
	temp.banned_upgrades.push_back("upgrade_attack_seed")
	temp.banned_upgrades.push_back("upgrade_range")
	
	# Brawler
	temp = load("res://items/characters/brawler/brawler_effect_1.tres")
	temp.value = 40		# 50 (Unarmed AtkSpd Bonus)
	temp = load("res://items/characters/brawler/brawler_data.tres")
	temp.banned_items.push_back("item_catling_gun")
	temp.banned_upgrades.push_back("upgrade_ranged_damage")
	temp_2 = load("res://items/characters/brawler/brawler_effect_4.tres")
	temp.effects.erase(temp_2)
	temp.effects.push_back(temp_2)
	temp_2.value = -140	# -50 (-70 after mods)
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/brawler_range_mods.tres")
	temp.effects.push_back(temp_2)
	
	# Bull
	temp = load("res://items/characters/bull/bull_data.tres")
	temp.banned_item_groups.push_back("range_and_attack_speed")
	temp.banned_item_groups.push_back("attack_speed")
	temp.banned_items.push_back("item_spider")
	temp.banned_items.push_back("item_triangle_of_power")
	temp.banned_upgrades.push_back("upgrade_lifesteal")
	temp.banned_upgrades.push_back("upgrade_attack_seed")
	temp.banned_upgrades.push_back("upgrade_range")
	temp = load("res://items/characters/bull/bull_effect_1.tres")
	temp.value = 15					# 20 (HP)
	temp = load("res://items/characters/bull/bull_effect_2.tres")
	temp.value = 12			# 15 (HP Regen)
	temp = load("res://items/characters/bull/bull_effect_3b.tres")
	temp.value = 33			# 50 (HP Regen Mod)
	temp = load("res://items/characters/bull/bull_effect_4.tres")
	temp.text_key = "new_effect_explode_on_hit"
	temp = load("res://items/characters/bull/bull_explosion_stats.tres")
	temp.damage = 25		# 30
	temp.scaling_stats = [ [ "stat_melee_damage", 2.5 ], [ "stat_ranged_damage", 2.5 ], [ "stat_elemental_damage", 2.5 ] ]	# 3.0x3
	
	# Chunky
	temp = load("res://items/characters/chunky/chunky_data.tres")
	temp.banned_upgrades.push_back("upgrade_lifesteal")
	
	# Crazy
#	temp = load("res://items/characters/crazy/crazy_data.tres")
#	temp_2 = load("res://items/characters/crazy/crazy_effect_3.tres")
#	temp.effects.erase(temp_2) # Remove starting Knife
	temp = load("res://items/characters/crazy/crazy_effect_4.tres")
	temp.value = -15 # -30 (Dodge)
	temp = load("res://items/characters/crazy/crazy_effect_5.tres")
	temp.value = -15 # -10 (Engineering)
	temp = load("res://items/characters/crazy/crazy_effect_6.tres")
	temp.value = -15 # -10 (Ranged Damage)
	
	# Cryptid
	temp = load("res://items/characters/cryptid/cryptid_data.tres")
	temp.wanted_tags.erase("exploration")
	temp.wanted_tags.push_back("exploration_cryptid")
	temp.banned_upgrades.push_back("upgrade_lifesteal")
	temp = load("res://items/characters/cryptid/cryptid_effect_1.tres")
	temp.value = 10 # 12 (Harvesting per Tree)
	temp.text_key = "new_effect_cryptid"
	temp = load("res://items/characters/cryptid/cryptid_effect_3.tres")
	temp.text_key = "new_effect_temp_stat_on_dodge"

	# Demon
	temp = load("res://items/characters/demon/demon_effect_1.tres")
	temp.value = 14 # 13 (Material to HP Ratio)
	
	# Doctor
	temp = load("res://items/characters/doctor/doctor_data.tres")
	temp_2 = load("res://items/characters/doctor/doctor_effect_4.tres")
	temp.effects.erase(temp_2) # Remove starting 5 Harvesting
	temp = load("res://items/characters/doctor/doctor_effect_2.tres")
	temp.value = 3  # 5 (HP Regen)
	
	# Engineer
	temp = load("res://items/characters/engineer/engineer_effect_1.tres")
	temp.value = 6  # 10 (Base Engineering)
	temp = load("res://items/characters/engineer/engineer_data.tres")
#	temp_2 = load("res://items/characters/engineer/engineer_effect_2.tres")
#	temp.effects.erase(temp_2) # Remove starting Wrench
	temp_2 = load("res://items/characters/engineer/engineer_effect_4.tres")
	temp.effects.erase(temp_2) # Remove original All-Damage Malus
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/engineer_elemental_damage_malus.tres")
	temp.effects.push_back(temp_2) # Add lower -20% Elemental Damage malus
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/engineer_non-elemental_damage_malus.tres")
	temp.effects.push_back(temp_2) # Re-add other Damage types still at -50%
	
	# Entrepreneur
	temp = load("res://items/characters/entrepreneur/entrepreneur_data.tres")
	temp.banned_items.push_back("item_piggy_bank")
	temp = load("res://items/characters/entrepreneur/entrepreneur_effect_0.tres")
	temp.value = -20	# -25
	
	# Explorer
	temp = load("res://items/characters/explorer/explorer_effect_1.tres")
	temp.value = 11   # 12 (Starting Trees)

	# Farmer
#	temp_2 = load("res://items/characters/farmer/farmer_effect_3.tres")
#	temp.effects.erase(temp_2) # Re-order to put downside at the end
#	temp.effects.push_back(temp_2)
	
	# Fisher
#	temp = load("res://items/characters/fisherman/fisherman_effect_0b.tres")
#	temp.value = 8		# 5 (HP)
	
	# Gladiator
	temp = load("res://items/characters/gladiator/gladiator_data.tres")
	temp.banned_upgrades.push_back("upgrade_ranged_damage")
	temp = load("res://items/characters/gladiator/gladiator_effect_5.tres")
	temp.value = -40  # -30

	# Glutton
	temp = load("res://items/characters/glutton/glutton_effect_2.tres")
	temp.text_key = "new_effect_explode_on_consumable"
	
	# Ghost
	temp = load("res://items/characters/ghost/ghost_data.tres")
	temp.banned_upgrades.push_back("upgrade_armor")
	
	# Golem
	temp = load("res://items/characters/golem/golem_effect_5.tres")
	temp.text_key = "new_effect_no_heal"
	
	# Jack
	temp = load("res://items/characters/jack/jack_effect_0.tres")
	temp.value = 120 # 125 (Damage vs Bosses)
	temp = load("res://items/characters/jack/jack_effect_3.tres")
	temp.value = 180 # 175 (Enemy HP)
	
	# King
	temp = load("res://items/characters/king/king_effect_1.tres")
	temp.value = 20 	# 25 (Damage%)
	temp.text_key = "BM_EFFECT_UNIQUE_TIER_IV_WEAPON_BONUS"
	temp = load("res://items/characters/king/king_effect_1b.tres")
	temp.value = 20 	# 25 (AtkSpd)
	temp.text_key = "BM_EFFECT_UNIQUE_TIER_IV_WEAPON_BONUS"	
	
	# Knight
	temp = load("res://items/characters/knight/knight_data.tres")
	temp.banned_upgrades.push_back("upgrade_harvesting")
	temp.banned_upgrades.push_back("upgrade_ranged_damage")
	temp = load("res://items/characters/knight/knight_effect_1.tres")
	temp.value = 3		# 2
	temp.nb_stat_scaled = 2 # 1 (2 melee per 1 armor -> 3 melee per 2 armor)
	temp = load("res://items/characters/knight/knight_effect_4.tres")
	temp.text_key = "new_effect_min_weapon_tier" # Hard-coded to change color from red to light green
	
	# Loud
	temp = load("res://items/characters/loud/loud_effect_1.tres")
	temp.value = 25		# 30
	temp = load("res://items/characters/loud/loud_effect_3.tres")
	temp.value = -5		# -3 (Harvesting per Wave)

	# Lucky
	temp = load("res://items/characters/lucky/lucky_effect_1.tres")
	temp.value = 60		# 100 (Starting Luck)
	temp = load("res://items/characters/lucky/lucky_effect_2.tres")
	temp.value = 40		# 25 (+% Luck Modificaitons)
	temp = load("res://items/characters/lucky/lucky_effect_4.tres")
	temp.value = -50	# -60 (Attack Speed)

	# Mage
	temp = load("res://items/characters/mage/mage_data.tres")
	temp_2 = load("res://items/characters/mage/mage_effect_7.tres")
	temp.effects.erase(temp_2)
	temp.effects.push_back(temp_2) # Re-order penalties so Engineering is shown first
	temp_2 = load("res://items/characters/mage/mage_effect_8.tres")
	temp.effects.erase(temp_2)
	temp.effects.push_back(temp_2) # Re-order penalties so Engineering is shown first
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/mage_descript_extra_sausage.tres")
	temp.effects.push_back(temp_2)
	temp = load("res://items/characters/mage/mage_effect_9.tres")
	temp.value = -33   # -50 (Engineering Modifications)
	
	# Masochist
	temp = load("res://items/characters/masochist/masochist_data.tres")
	temp.banned_items.push_back("item_crystal")
	temp.banned_items.push_back("item_triangle_of_power")
	temp = load("res://items/characters/masochist/masochist_effect_3.tres")
	temp.value = 15   # 20 (HP Regen)
	temp = load("res://items/characters/masochist/masochist_effect_4.tres")
	temp.value = 5    # 8 (Armor)
	temp = load("res://items/characters/masochist/masochist_effect_1.tres")
	temp.text_key = "new_effect_on_hit"

	# Mutant
	temp = load("res://items/characters/mutant/mutant_effect_1.tres")
	temp.value = -60  # -66 (XP Needed for Level-up)

	# One-armed
	temp = load("res://items/characters/one_arm/one_arm_data.tres")
	temp.banned_items = [ "item_jelly", "item_spider" ] # Added Spider
	# Provides the description text for the set-bonus effect (which is hard-coded) and has no description included for this effect itself because it is so minor
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/one-arm_no_dupe_weps.tres")
	temp.effects.push_back(temp_2)
	
	# Pacifist
	temp = load("res://items/characters/pacifist/pacifist_data.tres")
	temp.banned_items = [ "item_whistle", "item_bot_o_mine" ]
	temp.wanted_tags.push_back("stat_dodge")
	temp.banned_upgrades.push_back("upgrade_engineering")
	
	# Ranger
	temp = load("res://items/characters/ranger/ranger_data.tres")
	temp.banned_upgrades.push_back("upgrade_melee_damage")
#	temp_2 = load("res://items/characters/ranger/ranger_effect_3.tres")
#	temp.effects.erase(temp_2) # Remove starting Pistol
	temp = load("res://items/characters/ranger/ranger_effect_5.tres")
	temp.text_key = "new_effect_no_melee_weapons"

	# Renegade
	temp = load("res://items/characters/renegade/renegade_data.tres")
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/renegade_increasing_shop_prices.tres")
	temp.effects.insert(4,temp_2) # +2% Shop Price Per Wave
	temp_2 = load("res://items/characters/renegade/renegade_effect_5.tres")
	temp.effects.erase(temp_2)
	temp.effects.insert(5,temp_2) # Re-order Damage% Penalty
	temp = load("res://items/characters/renegade/renegade_effect_0a.tres")
	temp.text_key = "NEW_SHORT_EFFECT_PIERCING"
	temp = load("res://items/characters/renegade/renegade_effect_2.tres")
	temp.text_key = "new_effect_no_melee_weapons"
	
	# Sick
	temp = load("res://items/characters/sick/sick_data.tres")
	temp.wanted_tags = [  ]	# Had Lifesteal
	temp.banned_items = [ "item_weird_ghost", "item_crystal" ] # removed Tardigrade, added Crystal
	temp.banned_upgrades.push_back("upgrade_hp_regeneration")
	temp = load("res://items/characters/sick/sick_effect_2.tres")
	temp.value = 20					# 25 (Lifesteal)
	
	# Soldier
	temp = load("res://items/characters/soldier/soldier_effect_3.tres")
	temp.value = 125 # 200 (Pickup Range)
	
	# Speedy
	temp = load("res://items/characters/speedy/speedy_data.tres")
	temp.banned_items.push_back("item_barricade")
	temp = load("res://items/characters/speedy/speedy_effect_1.tres")
	temp.value = 20  # 30 (Speed)
	temp = load("res://items/characters/speedy/speedy_effect_4.tres")
	temp.value = -2  # -3 (Armor)
	
	# Streamer
	temp = load("res://items/characters/streamer/streamer_data.tres")
	temp.wanted_tags = [ "structure", "stand_still" ] # Adds existing Stand-Still Tag
	
	# Vagabond
	temp = load("res://items/characters/vagabond/vagabond_data.tres")
	temp.banned_items.push_back("item_focus")
	
	# Vampire
	temp = load("res://items/characters/vampire/vampire_data.tres")
	temp.banned_items.push_back("item_tardigrade")
	temp.banned_upgrades.push_back("upgrade_hp_regeneration")
	temp = load("res://items/characters/vampire/effects/vampire_effect_2e.tres")
	temp.value = -20				# -100 (Consumable Heal)
	
	# Wildling
#	temp = load("res://items/characters/wildling/wildling_data.tres")
#	temp_2 = load("res://items/characters/wildling/wildling_effect_2.tres")
#	temp.effects.erase(temp_2) # Remove starting Stick
	
	# Wounded
	temp = load("res://items/characters/wounded/wounded_data.tres")
	temp.banned_items.push_back("item_barricade")
	temp.banned_items.push_back("item_duct_tape")
	# These items are banned individually, but banning the item groups is cleaner and also makes Candy Bag not give garbage stats
	temp.banned_item_groups.push_back("hp_regeneration")
	temp.banned_item_groups.push_back("lifesteal")
	temp.banned_item_groups.push_back("lifesteal_and_hp_regeneration")
	temp.banned_item_groups.push_back("consumable_heal")
	temp.banned_item_groups.push_back("armor")

	## OTHER CHARACTER TEXT TWEAKS ##
	temp = load("res://items/characters/arms_dealer/arms_dealer_effect_1b.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS_ALL"
	
	temp = load("res://items/characters/artificer/artificer_effect_3.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	
	temp = load("res://items/characters/bull/bull_effect_3b.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS"
	temp = load("res://items/characters/bull/bull_effect_5.tres")
	temp.text_key = "new_effect_no_weapons"
	
	temp = load("res://items/characters/chunky/chunky_effect_2.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS"
	temp = load("res://items/characters/chunky/chunky_effect_3b.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	temp = load("res://items/characters/chunky/chunky_effect_3c.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	temp = load("res://items/characters/chunky/chunky_effect_4.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	
	temp = load("res://items/characters/cryptid/cryptid_effect_2.tres")
	temp.text_key = "NEW_EFFECT_GAIN_STAT_FOR_EVERY_TREE"
	
	temp = load("res://items/characters/cyborg/cyborg_effect_1a.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS"
	temp = load("res://items/characters/cyborg/cyborg_effect_1b.tres")
	temp.text_key = "NEW_EFFECT_CONVERT_STAT_TEMP_HALF_WAVE"
	temp = load("res://items/characters/cyborg/cyborg_effect_2.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	temp = load("res://items/characters/cyborg/cyborg_effect_3.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	temp = load("res://items/characters/cyborg/cyborg_effect_4.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"

	temp = load("res://items/characters/doctor/doctor_effect_4b.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS"	
	temp = load("res://items/characters/doctor/doctor_effect_6.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	
	temp = load("res://items/characters/engineer/engineer_effect_1b.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS"
	temp = load("res://items/characters/engineer/engineer_effect_4.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	
	temp = load("res://items/characters/entrepreneur/entrepreneur_effect_1.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS"
	temp = load("res://items/characters/entrepreneur/entrepreneur_effect_4.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS_ALL"	
	
	temp = load("res://items/characters/fisherman/fisherman_data.tres")
	temp_2 = load("res://items/characters/fisherman/fisherman_effect_4a.tres")
	temp.effects.erase(temp_2)
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/fisherman_effect_4a-newtext.tres")
	temp.effects.insert(5,temp_2)

	temp = load("res://items/characters/gladiator/gladiator_effect_3.tres")
	temp.text_key = "new_effect_no_ranged_weapons"
	
	temp = load("res://items/characters/glutton/glutton_data.tres")
	temp_2 = load("res://items/characters/glutton/glutton_effect_1.tres")
	temp.effects.erase(temp_2)
	temp_2 = load("res://mods-unpacked/DarkTwinge-BalanceMod/effects/glutton_effect_1-newtext.tres")
	temp.effects.insert(1,temp_2)
	
	temp = load("res://items/characters/golem/golem_effect_2.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS"
	temp = load("res://items/characters/golem/golem_effect_3.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS"
	
	temp = load("res://items/characters/hunter/hunter_effect_2.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS"
	temp = load("res://items/characters/hunter/hunter_effect_4.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	temp = load("res://items/characters/hunter/hunter_effect_5.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	
	temp = load("res://items/characters/knight/knight_effect_5.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	temp = load("res://items/characters/knight/knight_effect_7.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	temp = load("res://items/characters/knight/knight_effect_3.tres")
	temp.text_key = "new_effect_no_ranged_weapons"
	
	temp = load("res://items/characters/lich/lich_effect_3.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS_ALL"
	
	temp = load("res://items/characters/lucky/lucky_effect_2.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS"

	temp = load("res://items/characters/pacifist/pacifist_effect_2.tres")
	temp.text_key = "NEW_EFFECT_PACIFIST"
	
	temp = load("res://items/characters/mage/mage_effect_2.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS"
	temp = load("res://items/characters/mage/mage_effect_7.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	temp = load("res://items/characters/mage/mage_effect_8.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	temp = load("res://items/characters/mage/mage_effect_9.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"

	temp = load("res://items/characters/mutant/mutant_effect_1.tres")
	temp.text_key = "NEW_NEXT_LEVEL_XP_NEEDED"
	
	temp = load("res://items/characters/one_arm/one_arm_effect_2.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS_ALL"
	
	temp = load("res://items/characters/ranger/ranger_effect_4.tres")
	temp.key = "NEW_EFFECT_INCREASE_STAT_GAINS"
	temp = load("res://items/characters/ranger/ranger_effect_6.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	
	temp = load("res://items/characters/renegade/renegade_effect_5.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	
	
	temp = load("res://items/characters/baby/effects/baby_effect_4.tres")
	temp.text_key = "NEW_NEXT_LEVEL_XP_NEEDED"

	temp = load("res://items/characters/technomage/effects/technomage_effect_2.tres")
	temp.text_key = "NEW_NEXT_LEVEL_XP_NEEDED"
	temp = load("res://items/characters/technomage/effects/technomage_effect_3.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	temp = load("res://items/characters/technomage/effects/technomage_effect_4.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	
	temp = load("res://items/characters/vagabond/effects/vagabond_effect_1b.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"
	temp = load("res://items/characters/vagabond/effects/vagabond_effect_2.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"

	temp = load("res://items/characters/vampire/effects/vampire_effect_2.tres")
	temp.key = "NEW_EFFECT_REDUCE_STAT_GAINS"

	
	## STARTING WEAPONS ##
	# Baby
	temp = load("res://items/characters/baby/baby_data.tres")
	temp_2 = load("res://weapons/melee/ghost_axe/1/ghost_axe_data.tres")
	temp.starting_weapons.push_back(temp_2)
	# Remove
	temp_2 = load("res://weapons/ranged/taser/1/taser_data.tres")
	temp.starting_weapons.erase(temp_2)
	
	# Chunky
	temp = load("res://items/characters/chunky/chunky_data.tres")
	temp.banned_items.push_back("item_jetpack")
	temp.banned_items.push_back("item_estys_couch")
	temp_2 = load("res://weapons/ranged/potato_thrower/2/potato_thrower_2_data.tres")
	temp.starting_weapons.push_back(temp_2)
	
	# Crazy
	temp = load("res://items/characters/crazy/crazy_data.tres")
	temp_2 = load("res://weapons/ranged/crossbow/1/crossbow_data.tres")
	temp.starting_weapons.push_back(temp_2)
	# Remove
	temp_2 = load("res://weapons/melee/sharp_tooth/1/sharp_tooth_data.tres")
	temp.starting_weapons.erase(temp_2)
	
	# Cryptid
	temp = load("res://items/characters/cryptid/cryptid_data.tres")
	temp_2 = load("res://weapons/ranged/rail_gun/1/rail_gun_1_data.tres")
	temp.starting_weapons.push_back(temp_2)
	
	# Cyborg
	temp = load("res://items/characters/cyborg/cyborg_data.tres")
	temp_2 = load("res://weapons/ranged/medical_gun/1/medical_gun_data.tres")
	temp.starting_weapons.push_back(temp_2)
	# Remove
	temp_2 = load("res://weapons/ranged/crossbow/1/crossbow_data.tres")
	temp.starting_weapons.erase(temp_2)
	temp_2 = load("res://weapons/ranged/pistol/1/pistol_data.tres")
	temp.starting_weapons.erase(temp_2)

	# Demon
	temp = load("res://items/characters/demon/demon_data.tres")
	temp_2 = load("res://weapons/ranged/shuriken/1/shuriken_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/ranged/potato_thrower/2/potato_thrower_2_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/melee/rock/1/rock_data.tres")
	temp.starting_weapons.push_back(temp_2)
	
	# Engineer
	temp = load("res://items/characters/engineer/engineer_data.tres")
	# Remove
	temp_2 = load("res://weapons/melee/hammer/2/hammer_2_data.tres")
	temp.starting_weapons.erase(temp_2)
	
	# Entrepreneur
	temp = load("res://items/characters/entrepreneur/entrepreneur_data.tres")
	temp_2 = load("res://weapons/melee/screwdriver/1/screwdriver_data.tres")
	temp.starting_weapons.insert(10, temp_2)
	temp_2 = load("res://weapons/melee/sharp_tooth/1/sharp_tooth_data.tres")
	temp.starting_weapons.push_back(temp_2)
	
	# Explorer
	temp = load("res://items/characters/explorer/explorer_data.tres")	
	temp_2 = load("res://weapons/ranged/medical_gun/1/medical_gun_data.tres")
	temp.starting_weapons.insert(14, temp_2)		
	
	# Generalist
	temp = load("res://items/characters/generalist/generalist_data.tres")
	temp_2 = load("res://weapons/ranged/medical_gun/1/medical_gun_data.tres")
	temp.starting_weapons.insert(14, temp_2)
	# Remove
	temp_2 = load("res://weapons/melee/lightning_shiv/1/lightning_shiv_data.tres")
	temp.starting_weapons.erase(temp_2)
	
	# Gladiator
	temp = load("res://items/characters/gladiator/gladiator_data.tres")
	# Remove
	temp_2 = load("res://weapons/melee/sharp_tooth/1/sharp_tooth_data.tres")
	temp.starting_weapons.erase(temp_2)
	temp_2 = load("res://weapons/melee/hatchet/1/hatchet_data.tres")
	temp.starting_weapons.erase(temp_2)
	
	# Golem
	temp = load("res://items/characters/golem/golem_data.tres")
	temp_2 = load("res://weapons/melee/fighting_stick/1/fighting_stick_data.tres")
	temp.starting_weapons.push_back(temp_2)
	
	# Jack
	temp = load("res://items/characters/jack/jack_data.tres")
	temp_2 = load("res://weapons/melee/fighting_stick/1/fighting_stick_data.tres")
	temp.starting_weapons.push_back(temp_2)
	# Remove
	temp_2 = load("res://weapons/ranged/shuriken/1/shuriken_data.tres")
	temp.starting_weapons.erase(temp_2)	
###temp_2 = load("res://weapons/melee/wrench/1/wrench_data.tres")
###temp.starting_weapons.erase(temp_2)	
	
	# King
	temp = load("res://items/characters/king/king_data.tres")
	temp_2 = load("res://weapons/melee/flaming_knuckles/2/flaming_knuckles_2_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/melee/chopper/2/chopper_2_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/melee/cactus_mace/2/cactus_mace_2_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/ranged/icicle/2/icicle_2_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/ranged/wand/2/wand_2_data.tres")
	temp.starting_weapons.push_back(temp_2)
	
	# Lich
	temp = load("res://items/characters/lich/lich_data.tres")
	temp_2 = load("res://weapons/melee/cactus_mace/1/cactus_mace_data.tres")
	temp.starting_weapons.push_back(temp_2)	
	
	# Loud
	###temp = load("res://items/characters/loud/loud_data.tres")
	# Remove
	###temp_2 = load("res://weapons/melee/pruner/1/pruner_data.tres")
	###temp.starting_weapons.erase(temp_2)
	
	# Masochist
	temp = load("res://items/characters/masochist/masochist_data.tres")
	temp_2 = load("res://weapons/melee/hatchet/1/hatchet_data.tres")
	temp.starting_weapons.push_back(temp_2)
	
	# Mage
	temp = load("res://items/characters/mage/mage_data.tres")
	temp_2 = load("res://weapons/melee/wrench/1/wrench_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/melee/cactus_mace/1/cactus_mace_data.tres")
	temp.starting_weapons.push_back(temp_2)	
	
	# Mutant
	temp = load("res://items/characters/mutant/mutant_data.tres")
	temp_2 = load("res://weapons/melee/chopper/1/chopper_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/melee/hatchet/1/hatchet_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/melee/ghost_flint/1/ghost_flint_data.tres")
	temp.starting_weapons.push_back(temp_2)
	# Remove
	temp_2 = load("res://weapons/melee/ghost_axe/1/ghost_axe_data.tres")
	temp.starting_weapons.erase(temp_2)
	
	# Old
	temp = load("res://items/characters/old/old_data.tres")
	temp_2 = load("res://weapons/ranged/medical_gun/1/medical_gun_data.tres")
	temp.starting_weapons.insert(9, temp_2)	
	
	# One-armed
	temp = load("res://items/characters/one_arm/one_arm_data.tres")
	temp_2 = load("res://weapons/ranged/slingshot/1/slingshot_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/melee/sword/2/sword_2_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/melee/hammer/2/hammer_2_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/melee/flaming_knuckles/2/flaming_knuckles_2_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/ranged/fireball/2/fireball_2_data.tres")
	temp.starting_weapons.push_back(temp_2)
	
	# Pacifist
	temp = load("res://items/characters/pacifist/pacifist_data.tres")
	temp_2 = load("res://weapons/melee/rock/1/rock_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/melee/scissors/1/scissors_data.tres")
	temp.starting_weapons.push_back(temp_2)
	
	# Ranger
	temp = load("res://items/characters/ranger/ranger_data.tres")
	temp_2 = load("res://weapons/ranged/medical_gun/1/medical_gun_data.tres")
	temp.starting_weapons.insert(6, temp_2)
	# Remove
	temp_2 = load("res://weapons/ranged/pistol/1/pistol_data.tres")
	temp.starting_weapons.erase(temp_2)	
	
	# Saver
	temp = load("res://items/characters/saver/saver_data.tres")
	temp_2 = load("res://weapons/melee/stick/1/stick_data.tres")
	temp.starting_weapons.insert(5, temp_2)
	temp_2 = load("res://weapons/melee/torch/1/torch_data.tres")
	temp.starting_weapons.push_back(temp_2)
	
	# Sick
	temp = load("res://items/characters/sick/sick_data.tres")
	temp_2 = load("res://weapons/melee/chopper/1/chopper_data.tres")
	temp.starting_weapons.push_back(temp_2)
	
	# Soldier
	temp = load("res://items/characters/soldier/soldier_data.tres")
	temp_2 = load("res://weapons/ranged/medical_gun/1/medical_gun_data.tres")
	temp.starting_weapons.insert(9, temp_2)	
	
	# Vagabond
	temp = load("res://items/characters/vagabond/vagabond_data.tres")
	temp_2 = load("res://weapons/ranged/medical_gun/1/medical_gun_data.tres")
	temp.starting_weapons.push_back(temp_2)	
	temp_2 = load("res://weapons/melee/rock/1/rock_data.tres")
	temp.starting_weapons.push_back(temp_2)	
	temp_2 = load("res://weapons/melee/scissors/1/scissors_data.tres")
	temp.starting_weapons.push_back(temp_2)	
	# Remove
	temp_2 = load("res://weapons/melee/sharp_tooth/1/sharp_tooth_data.tres")
	temp.starting_weapons.erase(temp_2)
	temp_2 = load("res://weapons/melee/hatchet/1/hatchet_data.tres")
	temp.starting_weapons.erase(temp_2)
	temp_2 = load("res://weapons/ranged/laser_gun/1/laser_gun_data.tres")
	temp.starting_weapons.erase(temp_2)
	
	# Vampire
	temp = load("res://items/characters/vampire/vampire_data.tres")
	temp_2 = load("res://weapons/melee/cactus_mace/1/cactus_mace_data.tres")
	temp.starting_weapons.push_back(temp_2)
	
	# Well-rounded
	temp = load("res://items/characters/well_rounded/well_rounded_data.tres")
	temp_2 = load("res://weapons/melee/ghost_axe/1/ghost_axe_data.tres")
	temp.starting_weapons.push_back(temp_2)
	# Remove
	temp_2 = load("res://weapons/melee/ghost_flint/1/ghost_flint_data.tres")
	temp.starting_weapons.erase(temp_2)
	
	# Wildling
	temp = load("res://items/characters/wildling/wildling_data.tres")
	# Remove
	temp_2 = load("res://weapons/melee/sharp_tooth/1/sharp_tooth_data.tres")
	temp.starting_weapons.erase(temp_2)
	
	# Wounded
	temp = load("res://items/characters/wounded/wounded_data.tres")
	temp_2 = load("res://weapons/melee/claw/1/claw_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/melee/lightning_shiv/1/lightning_shiv_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/melee/spear/1/spear_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/ranged/crossbow/1/crossbow_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/ranged/shuriken/1/shuriken_data.tres")
	temp.starting_weapons.push_back(temp_2)
	temp_2 = load("res://weapons/ranged/revolver/1/revolver_data.tres")
	temp.starting_weapons.push_back(temp_2)
	# Remove
	temp_2 = load("res://weapons/melee/spiky_shield/1/spiky_shield_data.tres")
	temp.starting_weapons.erase(temp_2)
	temp_2 = load("res://weapons/melee/chopper/1/chopper_data.tres")
	temp.starting_weapons.erase(temp_2)
	temp_2 = load("res://weapons/melee/fist/1/fist_data.tres")
	temp.starting_weapons.erase(temp_2)
	temp_2 = load("res://weapons/melee/fighting_stick/1/fighting_stick_data.tres")
	temp.starting_weapons.erase(temp_2)
	temp_2 = load("res://weapons/ranged/smg/1/smg_data.tres")
	temp.starting_weapons.erase(temp_2)
