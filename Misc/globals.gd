extends Node
var STEAM_APP_ID = 2917350
var STEAM_DEMO_APP_ID = 3160750

var demo = false

var save_path = "user://sh_savefile.save"
var demo_save_path = "user://sh_demo_savefile.save" 
var music_volume = -15
var effect_volume = -25
var fullscreen_mode = true
var screen_resolution_x = 1280
var screen_resolution_y = 720
var language_selected = 0
var locale_list = ["en", "fr", "de", "es", "pl", "ru", "sch", "tch", "jp", "ko"]
var max_fps = 120

var game_speed = 1
var default_music_volume = music_volume
var default_effect_volume = effect_volume

var elaine_unlocked = false
var baldwin_unlocked = false
var jango_unlocked = false

var alaric_level = 1
var elaine_level = 1
var baldwin_level = 1
var jango_level = 1

var alaric_total_xp = 0
var elaine_total_xp = 0
var baldwin_total_xp = 0
var jango_total_xp = 0

var curse_level = 0

var alaric_curse_unlocked = 0
var elaine_curse_unlocked = 0
var baldwin_curse_unlocked = 0
var jango_curse_unlocked = 0


var achievement_stage_1 = false
var achievement_stage_2 = false
var achievement_stage_3 = false
var achievement_stage_4 = false
var achievement_stage_5 = false
var achievement_armor = false
var unlock_achiev_total_defeated:int = 0
var achievement_flawless = false
var achievement_gold = false
var achievement_health = false
var achievement_mana = false
var achievement_one_shot = false
var achievement_poison = false
var achievement_spend_shop = false
var achievement_strength = false
var achievement_thorns = false
var achievement_curse1 = false
var achievement_curse2 = false
var achievement_curse3 = false
var achievement_curse4 = false
var achievement_curse_alaric = false
var achievement_curse_elaine = false
var achievement_curse_baldwin = false
var achievement_curse_jango = false
var achievement_top_hat = false

var unlock_total_shop_items_bought = 0
var unlock_highest_damage_dealt_in_spin = 0
var unlock_total_elites_slain = 0

var top_hat_in_inventory = false

var xp_needed_to_lvl = [0, 2000, 5000, 10000, 16000, 22000, 28000, 35000, 35000]

var selected_passive

var symbol_chances = {
	"stage1":[80, 20, 0, 0, 0],
	"stage2":[55, 40, 5, 0, 0],
	"stage3":[35, 41, 20, 4, 0],
	"stage4":[10, 30, 40, 19, 1],
	"stage5":[0, 20, 55, 24, 5]
}
var symbol_chances_chest = {
	"stage1":[100, 0, 0, 0, 0],
	"stage2":[0, 100, 0, 0, 0],
	"stage3":[0, 0, 100, 0, 0],
	"stage4":[0, 0, 0, 100, 0],
	"stage5":[0, 0, 0, 0, 100]
}
var symbol_chances_shop = {
	"stage1":[40, 45, 15, 0, 0],
	"stage2":[20, 35, 40, 5, 0],
	"stage3":[0, 40, 45, 15, 0],
	"stage4":[0, 10, 45, 40, 5],
	"stage5":[0, 0, 30, 55, 15]
}
var rune_chances_shop = {
	"stage1":[0, 0, 100, 0, 0],
	"stage2":[0, 0, 75, 25, 0],
	"stage3":[0, 0, 40, 50, 10],
	"stage4":[0, 0, 20, 60, 20],
	"stage5":[0, 0, 0, 65, 35]
}
var retry_pressed = false

var stages = ["0", tr("STAGE1_NAME"), tr("STAGE2_NAME"), tr("STAGE3_NAME"), tr("STAGE4_NAME"), tr("STAGE5_NAME")]
var stages2 = ["0", tr("STAGE12_NAME"), tr("STAGE2_NAME"), tr("STAGE3_NAME"), tr("STAGE4_NAME"), tr("STAGE5_NAME")]
var stages_bgs = ["0","res://Textures/misc_textures/bg_forest.tres", "res://Textures/misc_textures/bg_coast.tres", "res://Textures/misc_textures/bg_desert.tres", "res://Textures/misc_textures/bg_fiery.tres", "res://Textures/misc_textures/bg_mountains.tres"]
var stages_colors = ["0", "78bf26" ,"4ca0cf", "efaa58", "c64a2a", "8abedf"]
var stages_colors2 = ["0", "559359" ,"4ca0cf", "efaa58", "c64a2a", "8abedf"]
@onready var game = get_tree().get_first_node_in_group("game")
@onready var camera = get_tree().get_first_node_in_group("camera")
@onready var main_menu = get_tree().get_first_node_in_group("main_menu")
@onready var character_select = main_menu.get_node("CharacterSelect")
var modifier_text = load("res://Misc/modifier_text.tscn").instantiate()
var damage_text = load("res://Misc/damagetext.tscn").instantiate()
var mana_text = load("res://Misc/manatext.tscn").instantiate()
var damage_text_famine = load("res://Misc/damagetext_famine.tscn").instantiate()
var destroy_particle = load("res://Misc/destroy_particle.tscn").instantiate()

var selected_character = "none"

var stage1_enemies:Array
var stage1_2_enemies:Array
var stage2_enemies:Array
var stage3_enemies:Array
var stage4_enemies:Array
var stage5_enemies:Array

var stage1_elites:Array
var stage1_2_elites:Array
var stage2_elites:Array
var stage3_elites:Array
var stage4_elites:Array
var stage5_elites:Array

var all_symbols:Array
var common_symbols:Array
var uncommon_symbols:Array
var rare_symbols:Array
var epic_symbols:Array
var legendary_symbols:Array

var common_melee_symbols:Array
var common_ranged_symbols:Array
var common_magic_symbols:Array
var common_armor_symbols:Array
var common_misc_symbols:Array
var uncommon_melee_symbols:Array
var uncommon_ranged_symbols:Array
var uncommon_magic_symbols:Array
var uncommon_armor_symbols:Array
var uncommon_misc_symbols:Array

var all_runes:Array
var rare_runes:Array
var epic_runes:Array
var legendary_runes:Array

var all_buffs:Array
var all_debuffs:Array

var empty_symbol = load("res://Symbols/empty.tscn").instantiate()

var map_layouts: Array


var game_theme = preload("res://Main_theme.tres")

func _process(_delta):
	#Steam.run_callbacks()
	steam_set_achievements()
	game = get_tree().get_first_node_in_group("game")
	camera = get_tree().get_first_node_in_group("camera")
	set_levels()
	
	if alaric_curse_unlocked > 5: alaric_curse_unlocked = 5
	if elaine_curse_unlocked > 5: elaine_curse_unlocked = 5
	if baldwin_curse_unlocked > 5: baldwin_curse_unlocked = 5
	if jango_curse_unlocked > 5: jango_curse_unlocked = 5
		
	if TranslationServer.get_locale().begins_with("sch"): 
		game_theme.default_font = load("res://Font/NotoSansSC-Medium.ttf")
	elif TranslationServer.get_locale().begins_with("tch"): 
		game_theme.default_font = load("res://Font/NotoSansTC-Medium.ttf")
	else: 
		game_theme.default_font = load("res://Font/NotoSans_ExtraCondensed-Bold.ttf")
		
	if demo == false:
		if unlock_total_shop_items_bought >= 5 and elaine_unlocked == false:
			elaine_unlocked = true
			Globals.save()
		if unlock_highest_damage_dealt_in_spin >= 300 and baldwin_unlocked == false: 
			baldwin_unlocked = true
			Globals.save()
		if unlock_total_elites_slain >= 25 and jango_unlocked == false: 
			jango_unlocked = true
			Globals.save()
		
	if DisplayServer.window_get_size().y > 900:
		DisplayServer.cursor_set_custom_image(load("res://Misc/cursor.png"))
	else:
		DisplayServer.cursor_set_custom_image(load("res://Misc/cursorsmall.png"))
		
	stages = ["0", tr("STAGE1_NAME"), tr("STAGE2_NAME"), tr("STAGE3_NAME"), tr("STAGE4_NAME"), tr("STAGE5_NAME")]
	stages2 = ["0", tr("STAGE12_NAME"), tr("STAGE2_NAME"), tr("STAGE3_NAME"), tr("STAGE4_NAME"), tr("STAGE5_NAME")]
func _ready():
	if Globals.demo == true: 
		STEAM_APP_ID = 3160750
		save_path = demo_save_path
		
	_initialize_steam()
	load_data()
	#DisplayServer.window_set_min_size(Vector2i(1152, 648))
	for filePath in DirAccess.get_files_at("res://Symbols/Melee_Symbols/"):  
		all_symbols.append(load("res://Symbols/Melee_Symbols/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Symbols/Ranged_Symbols/"):  
		all_symbols.append(load("res://Symbols/Ranged_Symbols/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Symbols/Magic_Symbols/"):  
		all_symbols.append(load("res://Symbols/Magic_Symbols/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Symbols/Misc_Symbols/"):  
		all_symbols.append(load("res://Symbols/Misc_Symbols/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Symbols/Armor_Symbols/"):  
		all_symbols.append(load("res://Symbols/Armor_Symbols/" + filePath).instantiate())
		
	for filePath in DirAccess.get_files_at("res://Runes/"):  
		all_runes.append(load("res://Runes/" + filePath).instantiate())
		
	for filePath in DirAccess.get_files_at("res://Status_Effects/Debuffs/"):  
		all_debuffs.append(load("res://Status_Effects/Debuffs/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Status_Effects/Buffs/"):  
		all_buffs.append(load("res://Status_Effects/Buffs/" + filePath).instantiate())
		
	for symbol in all_symbols:
		if symbol.get("rarity") == tr("COMMON_TEXT"):
			common_symbols.append(symbol)
		if symbol.get("rarity") == tr("UNCOMMON_TEXT"):
			uncommon_symbols.append(symbol)
		if symbol.get("rarity") == tr("RARE_TEXT"):
			rare_symbols.append(symbol)
		if symbol.get("rarity") == tr("EPIC_TEXT"):
			epic_symbols.append(symbol)
		if symbol.get("rarity") == tr("LEGENDARY_TEXT"):
			legendary_symbols.append(symbol)
			
	for symbol in common_symbols:
		if symbol.get("weapon_type") == "Melee":
			common_melee_symbols.append(symbol)
		if symbol.get("weapon_type") == "Ranged":
			common_ranged_symbols.append(symbol)
		if symbol.get("weapon_type") == "Magic":
			common_magic_symbols.append(symbol)
		if symbol.get("weapon_type") == "Armor":
			common_armor_symbols.append(symbol)
		if symbol.get("weapon_type") == "Misc":
			common_misc_symbols.append(symbol)
			
	for symbol in uncommon_symbols:
		if symbol.get("weapon_type") == "Melee":
			uncommon_melee_symbols.append(symbol)
		if symbol.get("weapon_type") == "Ranged":
			uncommon_ranged_symbols.append(symbol)
		if symbol.get("weapon_type") == "Magic":
			uncommon_magic_symbols.append(symbol)
		if symbol.get("weapon_type") == "Armor":
			uncommon_armor_symbols.append(symbol)
		if symbol.get("weapon_type") == "Misc":
			uncommon_misc_symbols.append(symbol)
			
	for rune in all_runes:
		if rune.get("rarity") == tr("RARE_TEXT"):
			rare_runes.append(rune)
		if rune.get("rarity") == tr("EPIC_TEXT"):
			epic_runes.append(rune)
		if rune.get("rarity") == tr("LEGENDARY_TEXT"):
			legendary_runes.append(rune)
			
	for filePath in DirAccess.get_files_at("res://Misc/Map Gen/map_layouts/"):  
			map_layouts.append(load("res://Misc/Map Gen/map_layouts/" + filePath))
			
	for filePath in DirAccess.get_files_at("res://Enemies/Stage1/"):  
		stage1_enemies.append(load("res://Enemies/Stage1/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Enemies/Stage1_2/"):  
		stage1_2_enemies.append(load("res://Enemies/Stage1_2/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Enemies/Stage2/"):  
		stage2_enemies.append(load("res://Enemies/Stage2/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Enemies/Stage3/"):  
		stage3_enemies.append(load("res://Enemies/Stage3/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Enemies/Stage4/"):  
		stage4_enemies.append(load("res://Enemies/Stage4/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Enemies/Stage5/"):  
		stage5_enemies.append(load("res://Enemies/Stage5/" + filePath).instantiate())
			
	for filePath in DirAccess.get_files_at("res://Enemies/Elites/Stage1/"):  
		stage1_elites.append(load("res://Enemies/Elites/Stage1/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Enemies/Elites/Stage1_2/"):  
		stage1_2_elites.append(load("res://Enemies/Elites/Stage1_2/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Enemies/Elites/Stage2/"):  
		stage2_elites.append(load("res://Enemies/Elites/Stage2/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Enemies/Elites/Stage3/"):  
		stage3_elites.append(load("res://Enemies/Elites/Stage3/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Enemies/Elites/Stage4/"):  
		stage4_elites.append(load("res://Enemies/Elites/Stage4/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Enemies/Elites/Stage5/"):  
		stage5_elites.append(load("res://Enemies/Elites/Stage5/" + filePath).instantiate())
	
func save():
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(music_volume)
	file.store_var(effect_volume)
	file.store_var(fullscreen_mode)
	file.store_var(game_speed)
	file.store_var(screen_resolution_x)
	file.store_var(screen_resolution_y)
	file.store_var(max_fps)
	file.store_var(elaine_unlocked)
	file.store_var(baldwin_unlocked)
	file.store_var(jango_unlocked)
	file.store_var(alaric_total_xp)
	file.store_var(elaine_total_xp)
	file.store_var(baldwin_total_xp)
	file.store_var(jango_total_xp)
	file.store_var(unlock_total_shop_items_bought)
	file.store_var(unlock_highest_damage_dealt_in_spin)
	file.store_var(unlock_total_elites_slain)
	file.store_var(unlock_achiev_total_defeated)
	file.store_var(alaric_curse_unlocked)
	file.store_var(elaine_curse_unlocked)
	file.store_var(baldwin_curse_unlocked)
	file.store_var(jango_curse_unlocked)
	file.store_var(language_selected)

func load_data():
	
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		Globals.music_volume = file.get_var(music_volume)
		Globals.effect_volume = file.get_var(effect_volume)
		Globals.fullscreen_mode = file.get_var(fullscreen_mode)
		Globals.game_speed = file.get_var(game_speed)
		Globals.screen_resolution_x = file.get_var(screen_resolution_x)
		Globals.screen_resolution_y = file.get_var(screen_resolution_y)
		Globals.max_fps = file.get_var(max_fps)
		Engine.max_fps = int(Globals.max_fps)
		if fullscreen_mode == true:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		if fullscreen_mode == false:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_size(Vector2i(screen_resolution_x, screen_resolution_y))
			
		Globals.elaine_unlocked = file.get_var(elaine_unlocked)
		Globals.baldwin_unlocked  = file.get_var(baldwin_unlocked)
		Globals.jango_unlocked  = file.get_var(jango_unlocked)
		Globals.alaric_total_xp = file.get_var(alaric_total_xp)
		Globals.elaine_total_xp = file.get_var(elaine_total_xp)
		Globals.baldwin_total_xp = file.get_var(baldwin_total_xp)
		Globals.jango_total_xp = file.get_var(jango_total_xp)
		Globals.unlock_total_shop_items_bought = file.get_var(unlock_total_shop_items_bought)
		Globals.unlock_highest_damage_dealt_in_spin = file.get_var(unlock_highest_damage_dealt_in_spin)
		Globals.unlock_total_elites_slain = file.get_var(unlock_total_elites_slain)
		Globals.unlock_achiev_total_defeated = file.get_var(unlock_achiev_total_defeated)
		Globals.alaric_curse_unlocked = file.get_var(alaric_curse_unlocked)
		Globals.elaine_curse_unlocked = file.get_var(elaine_curse_unlocked)
		Globals.baldwin_curse_unlocked = file.get_var(baldwin_curse_unlocked)
		Globals.jango_curse_unlocked = file.get_var(jango_curse_unlocked)
		Globals.language_selected = file.get_var(language_selected)
		TranslationServer.set_locale(locale_list[Globals.language_selected])
	elif FileAccess.file_exists(demo_save_path):
		var file = FileAccess.open(demo_save_path, FileAccess.READ)
		Globals.music_volume = file.get_var(music_volume)
		Globals.effect_volume = file.get_var(effect_volume)
		Globals.fullscreen_mode = file.get_var(fullscreen_mode)
		Globals.game_speed = file.get_var(game_speed)
		Globals.screen_resolution_x = file.get_var(screen_resolution_x)
		Globals.screen_resolution_y = file.get_var(screen_resolution_y)
		Globals.max_fps = file.get_var(max_fps)
		Engine.max_fps = int(Globals.max_fps)
		if fullscreen_mode == true:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		if fullscreen_mode == false:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_size(Vector2i(screen_resolution_x, screen_resolution_y))
			
		Globals.elaine_unlocked = file.get_var(elaine_unlocked)
		Globals.elaine_unlocked = false
		Globals.baldwin_unlocked  = file.get_var(baldwin_unlocked)
		Globals.baldwin_unlocked = false
		Globals.jango_unlocked  = file.get_var(jango_unlocked)
		Globals.jango_unlocked = false
		Globals.alaric_total_xp = file.get_var(alaric_total_xp)
		Globals.elaine_total_xp = file.get_var(elaine_total_xp)
		Globals.baldwin_total_xp = file.get_var(baldwin_total_xp)
		Globals.jango_total_xp = file.get_var(jango_total_xp)
		Globals.unlock_total_shop_items_bought = file.get_var(unlock_total_shop_items_bought)
		Globals.unlock_highest_damage_dealt_in_spin = file.get_var(unlock_highest_damage_dealt_in_spin)
		Globals.unlock_total_elites_slain = file.get_var(unlock_total_elites_slain)
		Globals.unlock_achiev_total_defeated = file.get_var(unlock_achiev_total_defeated)
		Globals.alaric_curse_unlocked = file.get_var(alaric_curse_unlocked)
		Globals.elaine_curse_unlocked = file.get_var(elaine_curse_unlocked)
		Globals.baldwin_curse_unlocked = file.get_var(baldwin_curse_unlocked)
		Globals.jango_curse_unlocked = file.get_var(jango_curse_unlocked)
		Globals.language_selected = file.get_var(language_selected)
		TranslationServer.set_locale(locale_list[Globals.language_selected])
	else:
		print("no data saved - save file was not found - this is okay if this is the first game launch")
func set_levels():
	if alaric_total_xp > xp_needed_to_lvl[7]: alaric_level = 8
	elif alaric_total_xp > xp_needed_to_lvl[6]: alaric_level = 7
	elif alaric_total_xp > xp_needed_to_lvl[5]: alaric_level = 6
	elif alaric_total_xp > xp_needed_to_lvl[4]: alaric_level = 5
	elif alaric_total_xp > xp_needed_to_lvl[3]: alaric_level = 4
	elif alaric_total_xp > xp_needed_to_lvl[2]: alaric_level = 3
	elif alaric_total_xp > xp_needed_to_lvl[1]: alaric_level = 2
	elif alaric_total_xp < xp_needed_to_lvl[1]: alaric_level = 1
	
	if elaine_total_xp > xp_needed_to_lvl[7]: elaine_level = 8
	elif elaine_total_xp > xp_needed_to_lvl[6]: elaine_level = 7
	elif elaine_total_xp > xp_needed_to_lvl[5]: elaine_level = 6
	elif elaine_total_xp > xp_needed_to_lvl[4]: elaine_level = 5
	elif elaine_total_xp > xp_needed_to_lvl[3]: elaine_level = 4
	elif elaine_total_xp > xp_needed_to_lvl[2]: elaine_level = 3
	elif elaine_total_xp > xp_needed_to_lvl[1]: elaine_level = 2
	elif elaine_total_xp < xp_needed_to_lvl[1]: elaine_level = 1
	
	if baldwin_total_xp > xp_needed_to_lvl[7]: baldwin_level = 8
	elif baldwin_total_xp > xp_needed_to_lvl[6]: baldwin_level = 7
	elif baldwin_total_xp > xp_needed_to_lvl[5]: baldwin_level = 6
	elif baldwin_total_xp > xp_needed_to_lvl[4]: baldwin_level = 5
	elif baldwin_total_xp > xp_needed_to_lvl[3]: baldwin_level = 4
	elif baldwin_total_xp > xp_needed_to_lvl[2]: baldwin_level = 3
	elif baldwin_total_xp > xp_needed_to_lvl[1]: baldwin_level = 2
	elif baldwin_total_xp < xp_needed_to_lvl[1]: baldwin_level = 1
	
	if jango_total_xp > xp_needed_to_lvl[7]: jango_level = 8
	elif jango_total_xp > xp_needed_to_lvl[6]: jango_level = 7
	elif jango_total_xp > xp_needed_to_lvl[5]: jango_level = 6
	elif jango_total_xp > xp_needed_to_lvl[4]: jango_level = 5
	elif jango_total_xp > xp_needed_to_lvl[3]: jango_level = 4
	elif jango_total_xp > xp_needed_to_lvl[2]: jango_level = 3
	elif jango_total_xp > xp_needed_to_lvl[1]: jango_level = 2
	elif jango_total_xp < xp_needed_to_lvl[1]: jango_level = 1
func _initialize_steam():
	if demo == false:
		OS.set_environment("SteamAppId", str(STEAM_APP_ID))
		OS.set_environment("SteamGameId", str(STEAM_APP_ID))
	if demo == true:
		OS.set_environment("SteamAppId", str(STEAM_DEMO_APP_ID))
		OS.set_environment("SteamGameId", str(STEAM_DEMO_APP_ID))
		
	#var INIT: Dictionary = Steam.steamInit(false)
	#print("Did steam initialize?= " + str(INIT))
func steam_set_achievements():
	#Steam.storeStats()
	#if elaine_unlocked == true:
		#Steam.setAchievement("ELAINE_UNLOCKED")
	#if baldwin_unlocked == true:
		#Steam.setAchievement("BALDWIN_UNLOCKED")
	#if jango_unlocked == true:
		#Steam.setAchievement("JANGO_UNLOCKED")
	#if alaric_total_xp >= xp_needed_to_lvl[-1]:
		#Steam.setAchievement("ALARIC_MASTERY")
	#if elaine_total_xp >= xp_needed_to_lvl[-1]:
		#Steam.setAchievement("ELAINE_MASTERY")
	#if baldwin_total_xp >= xp_needed_to_lvl[-1]:
		#Steam.setAchievement("BALDWIN_MASTERY")
	#if jango_total_xp >= xp_needed_to_lvl[-1]:
		#Steam.setAchievement("JANGO_MASTERY")
	#if achievement_stage_1 == true:
		#Steam.setAchievement("STAGE_1")
	#if achievement_stage_2 == true:
		#Steam.setAchievement("STAGE_2")
	#if achievement_stage_3 == true:
		#Steam.setAchievement("STAGE_3")
	#if achievement_stage_4 == true:
		#Steam.setAchievement("STAGE_4")
	#if achievement_stage_5 == true:
		#Steam.setAchievement("STAGE_5")
	#if achievement_armor == true:
		#Steam.setAchievement("ARMOR")
	#if Globals.game != null and Globals.get("game"):
		#if Globals.game.get("stat_highest_damage_dealt_in_spin") >= 777:
			#Steam.setAchievement("BIG_HIT")
	#if game != null and Globals.get("game"):
		#if Globals.game.get("stat_golden_chests_opened") >= 5:
			#Steam.setAchievement("CHEST")
	#if unlock_achiev_total_defeated and unlock_achiev_total_defeated >= 5:
		#Steam.setAchievement("DIE")
	#if achievement_flawless == true:
		#Steam.setAchievement("FLAWLESS")
	#if achievement_gold == true:
		#Steam.setAchievement("GOLD")
	#if achievement_top_hat == true:
		#Steam.setAchievement("TOP_HAT")
		#
	#if achievement_health == true:
		#Steam.setAchievement("HEALTH")
	#if achievement_mana == true:
		#Steam.setAchievement("MANA")
	#if achievement_one_shot == true:
		#Steam.setAchievement("ONE_SHOT")
	#if achievement_poison == true:
		#Steam.setAchievement("POISON")
	#if achievement_spend_shop == true:
		#Steam.setAchievement("GOLD_SHOP")
	#if achievement_strength == true:
		#Steam.setAchievement("STRENGTH")
	#if achievement_thorns == true:
		#Steam.setAchievement("THORNS")
		#
	#if achievement_curse1 == true:
		#Steam.setAchievement("CURSE1_ANY")
	#if achievement_curse2 == true:
		#Steam.setAchievement("CURSE2_ANY")
	#if achievement_curse3 == true:
		#Steam.setAchievement("CURSE3_ANY")
	#if achievement_curse4 == true:
		#Steam.setAchievement("CURSE4_ANY")
		#
	#if achievement_curse_alaric == true:
		#Steam.setAchievement("CURSE5_ALARIC")
	#if achievement_curse_elaine == true:
		#Steam.setAchievement("CURSE5_ELAINE")
	#if achievement_curse_baldwin == true:
		#Steam.setAchievement("CURSE5_BALDWIN")
	#if achievement_curse_jango == true:
		#Steam.setAchievement("CURSE5_JANGO")
	pass
		
		
func _notification(what: int) -> void:
	match what:
		NOTIFICATION_APPLICATION_FOCUS_OUT:
			var tween = get_tree().create_tween()
			tween.tween_method(func(v): AudioServer.set_bus_volume_db(0, v), 0, -80, 0.5)
			tween.tween_callback(AudioServer.set_bus_mute.bind(0, true))
		NOTIFICATION_APPLICATION_FOCUS_IN:
			var tween = get_tree().create_tween()
			tween.tween_callback(AudioServer.set_bus_mute.bind(0, false))
			tween.tween_method(func(v): AudioServer.set_bus_volume_db(0, v), -80, 0, 0.5)
		
func update_buff_debuff_list():
	all_debuffs.clear()
	all_buffs.clear()
	for filePath in DirAccess.get_files_at("res://Status_Effects/Debuffs/"):  
		all_debuffs.append(load("res://Status_Effects/Debuffs/" + filePath).instantiate())
	for filePath in DirAccess.get_files_at("res://Status_Effects/Buffs/"):  
		all_buffs.append(load("res://Status_Effects/Buffs/" + filePath).instantiate())
		
		
		
		
		
		
