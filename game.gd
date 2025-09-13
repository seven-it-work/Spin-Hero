extends Control
# ========== 节点引用声明 ==========
# 符号掉落概率表
@onready var symbol_chances = Globals.symbol_chances
# 宝箱符号掉落概率表
@onready var symbol_chances_chest = Globals.symbol_chances_chest
# 商店符文掉落概率表
@onready var rune_chances = Globals.rune_chances_shop
# 背包物品显示容器
@onready var invitems = $PlayerUI/Inventory/VScrollBar/InventoryDisplayItems
# 背包物品存储容器
@onready var invstorage = $PlayerUI/Inventory/InventoryStorage
# 背包面板
@onready var inventory_panel = $PlayerUI/Inventory
# 背包物品数量文本
@onready var inventory_text = $PlayerUI/Inventory/InvText
# 近战伤害总和文本
@onready var meleesum = get_node("Icons/MeleeDamageSum/Label")
# 远程伤害总和文本
@onready var rangedsum = get_node("Icons/RangedDamageSum/Label")
# 魔法伤害总和文本
@onready var magicsum = get_node("Icons/MagicDamageSum/Label")
# 护甲总和文本
@onready var armorsum = get_node("Icons/ArmorSum/Label")
# 旋转按钮
@onready var spin_button = $PlayerUI/SpinButton
# 伤害显示延迟
@onready var dealdmg_timer = get_node("Icons/dealdmg")
# 攻击延迟
@onready var delayafterattack = get_node("Enemy/DelayAfterAttack")
# 敌人状态延迟
@onready var statusdelay_time = get_node("Enemy/StatusDelay")
# 敌人状态完成延迟
@onready var statusdone_time = get_node("Enemy/StatusDone")
# 第一列符号容器
@onready var column1 = get_node("SlotGrid/Column1")
# 第二列符号容器
@onready var column2 = get_node("SlotGrid/Column2")
# 第三列符号容器
@onready var column3 = get_node("SlotGrid/Column3")
# 第四列符号容器
@onready var column4 = get_node("SlotGrid/Column4")
# 第五列符号容器
@onready var column5 = get_node("SlotGrid/Column5")
# 所有列容器
@onready var columns = [column1, column2, column3, column4, column5]
# 动画播放器
@onready var animation = get_node("AnimationPlayer")
# 符文动画播放器
@onready var rune_animation = get_node("Runes")
# 伤害文本预制体
@onready var damagetext = preload("res://Misc/damagetext.tscn")
# 金币飞行动画预制体
@onready var coinflying = preload("res://Misc/coinflying.tscn")
# 符号数量文本预制体
@onready var symbolcounttext = preload("res://Misc/symbol_count_text.tscn")
# 伤害粒子预制体
@onready var deal_damage_particle = preload("res://Misc/deal_damage_particle.tscn")
# 稀有度阴影预制体
@onready var rarity_shadow = preload("res://Misc/rarity_shadow.tscn")
# 计算延迟
@onready var delayafter_calcdone = get_node("SlotGrid/DelayCalcDone")
# 优先级计算延迟
@onready var delayafter_priodone = get_node("SlotGrid/DelayPrioDone")
# 符号选择菜单
@onready var symbol_select_menu = get_node("SymbolSelect")
# 提示框
@onready var tooltip = get_node("Tooltip")
# 状态提示框
@onready var status_tooltip = $StatusTooltip
# 服务提示框
@onready var service_tooltip = $ServiceTooltip
# 符文提示框
@onready var rune_tooltip = $RuneTooltip
# 选项数字列表
@onready var optionnumber_list = [get_node("SymbolSelect/Option1"),get_node("SymbolSelect/Option2"),get_node("SymbolSelect/Option3")]
# 符文选项数字列表
@onready var optionnumber_list_rune = [$RuneSelect/Option1_Rune,$RuneSelect/Option2_Rune]
# 选项列表
@onready var option_list: Array
# 随机选择
@onready var pickrandom
# 空符号
@onready var empty = Globals.empty_symbol
# 普通符号
@onready var common_symbols = Globals.common_symbols
# 稀有符号
@onready var uncommon_symbols = Globals.uncommon_symbols
# 稀有符号
@onready var rare_symbols = Globals.rare_symbols
# 史诗符号
@onready var epic_symbols = Globals.epic_symbols
# 神话符号
@onready var legendary_symbols = Globals.legendary_symbols
# 地图按钮
@onready var map_button = $Map_button
# 地图打开音效
@onready var map_open_sfx = $Sounds/Effects/map_open
# 地图关闭音效
@onready var map_close_sfx = $Sounds/Effects/map_close
# 地图选择音效
@onready var map_select_sfx = $Sounds/Effects/map_select
# 是否有钥匙
@onready var has_key = false
# 钥匙使用
@onready var key_used = null
# 宝箱金币
@onready var gold_in_chest = 0
# 宝箱掉落稀有度
@onready var loot_rarity_in_chest = 0 # 0 - common, 1 - uncommon etc
# 当前敌人
@onready var currentenemy = get_node("Enemy/CurrentEnemy")
# 重试按钮
@onready var retry_pressed = false
# 敌人状态
@onready var statuses_enemy = $Enemy/StatusEffectsEnemy
# 符文背景
@onready var rune_bg = $RunesVignette
# 敌人意图
@onready var enemy_intents = $Enemy/Center/EnemyIntents
# 最后一敌人
@onready var last_enemy
# 计算音效

@onready var calc_sound = get_node("Sounds/Effects/calcsound")
# 近战伤害
var meleedamage = 0
# 远程伤害
var rangeddamage = 0
# 魔法伤害
var magicdamage = 0
# 护甲
var armor = 0
# 最大生命值
var max_health = 80
# 当前生命值
var current_health:int = max_health
# 最大魔法值
var max_mana = 25
# 当前魔法值
var current_mana:int = max_mana
# 符号移除数量
var symbol_removal_count = 0
# 重roll数量
var reroll_count = 0
# 金币数量
var gold_count = 0
# 金币 multiplier
var gold_multiplier = 1
# 精英金币 multiplier
var elite_gold_multiplier = 1
# boss金币 multiplier
var boss_gold_multiplier = 1
# 背包物品数组
var inventory_array: Array
# 背包物品字典
var inventory: Dictionary
# 当前敌人
@onready var enemy = $Enemy/CurrentEnemy.get_child(0)
# 伊莲娜折扣
var elaine_discounts = 0

# 当前角色
var selected_character = "none"
# 阶段
var stage = 0
# 阶段变种
var stage_variant = 1
# 伤害缩放速度
var damage_scale_speed = 0.3
# 生命值缩放速度
var health_scale_speed = 0.6
# 伤害缩放
var damage_scaling = 1 + 1.5 #because of the campfire 5 symbols
# 生命值缩放
var health_scaling = 1 + 2.4 #because of the campfire 5 symbols
# 悬浮物品
var hovered_item 
# 悬浮状态
var hovered_status
# 悬浮符文
var hovered_rune
# 悬浮被动
var hovered_passive
# 悬浮商店物品
var hovered_shop_item
# boss战
var boss_encounter = false
# 最终boss
var final_boss = false
# 精英战
var elite_encounter = false
# corrupted精英战
var corrupted_elite_encounter = false
# 玩家在商店
var player_in_shop = false
# 精英 affix
var elite_affix
#  dummy base armor gain
var dummy_base_armor_gain
# 阿里卡 revive
var alaric_revive_used = false
# 剑豪 ambush
var jango_ambush_active = false
# 自动spin
var auto_spin = false
# 第一次spin
var first_spin = false
# 进入商店金币
var gold_on_enter_shop:int

# 购买治疗
var heal_bought = 0
# 购买重置
var reset_bought = 0
# 购买重roll
var reroll_bought = 0
# 购买移除
var removal_bought = 0

# 爆炸物爆炸数量
var explosives_exploded = 0
# 帽子
var top_hat_found = false

#statistics
var stat_total_enemies_killed = 0 #
var stat_elites_killed = 0 #
var stat_wooden_chests_opened = 0 #
var stat_golden_chests_opened = 0 #
var stat_total_damage_dealt = 0 #
var stat_strength_damage_dealt = 0 #
var stat_agility_damage_dealt = 0 #
var stat_magic_damage_dealt = 0 #
var stat_highest_damage_dealt_in_spin = 0 #
var stat_burning_damage_dealt = 0 #
var stat_poison_damage_dealt = 0 #
var stat_bleeding_damage_dealt = 0 #
var stat_thorns_damage_dealt = 0 #
var stat_total_armor_gained = 0 #
var stat_total_damage_taken = 0 #
var stat_total_gold_gained = 0 #
var stat_gold_gained_from_normal_fights = 0 #
var stat_gold_gained_from_elites = 0 # 
var stat_gold_gained_from_chests = 0 #
var stat_gold_gained_from_bossess = 0 #
var stat_explosive_damage_dealt = 0 #

var bundle1_gold = 0
var bundle2_gold = 0
var bundle3_gold = 0
var bundle4_gold = 0
var bundle5_gold = 0

func _ready():
	print("Started the game with " + str(Globals.selected_character) + ", using passive " + str(Globals.selected_passive))
	Engine.time_scale = Globals.game_speed
	next_stage()
	starter_inventory()
	set_inventory_storage()
	update_inventory_display()
	$MapScreen.visible = true
	$Map_button.visible = false
	$AutoSpin.visible = false
	$Gamespeed.visible = false
	set_player_character()
	reset_damage()
	
func _process(_delta):
	# 检查是否显示悬浮物品提示
	if column1.get_child_count() < 5 and symbol_select_menu.visible == false: show_tooltip_inv()
	show_tooltip_status()
	show_tooltip_rune()
	show_tooltip_curse()
	shop_show_service_tooltip()
	shop_scale_on_hover()
	set_player_health_mana()
	debuff_weakness_enemy()
	debuff_frail_enemy()
	toggle_particles()
	set_enemy_health()
	gamespeed_button_icon()
	$PlayerUITOP/gold_counter/goldnumber.text = str(gold_count)
	meleesum.text = str(meleedamage)
	rangedsum.text = str(rangeddamage)
	magicsum.text = str(magicdamage)
	armorsum.text = str(armor)
	$Victory/DemoMessage/Thanks_Title.text = tr("PROLOGUE_MESSAGE_1")
	$PlayerUI/Inventory/RemoveSymbolButton/SymbolRemovalCount.text = str(symbol_removal_count)
	get_node("SymbolSelect/RerollButton/RerollCount").text = str(reroll_count)
	$RuneSelect/RerollButtonRune/RerollCount.text = str(reroll_count)
	for intent in enemy_intents.get_children():
		if intent.get("intent_name") == "attack":
			intent.set("value", enemy.get("damage"))
	
	if elite_encounter == true: elite_gold_multiplier = 2.5
	if elite_encounter == true and Globals.selected_character == "jango" and Globals.selected_passive == 1: elite_gold_multiplier = 7.5
	elif elite_encounter == false: elite_gold_multiplier = 1
	if boss_encounter == true: boss_gold_multiplier = 5
	elif boss_encounter == false: boss_gold_multiplier = 1
	
	if corrupted_elite_encounter == true:
		$Enemy/Corrupted_particle.visible = true
	elif corrupted_elite_encounter == false:
		$Enemy/Corrupted_particle.visible = false
		
	check_for_achievements()
func add_item(item_name):
	reset_damage()
	var got_item = false
	var key_value
	if inventory[empty] > 0:
		inventory[empty] -= 1
	for key in inventory.keys():
		if key.get("symbol_name") == item_name.get("symbol_name"):
			got_item = true
			key_value = key
	if got_item: 
		inventory[key_value] += 1
	else: inventory[item_name] = 1 
	update_inventory_display()
func destroy_symbol(symbol):
	var destroy_particle = Globals.destroy_particle.duplicate()
	add_child(destroy_particle)
	destroy_particle.global_position = symbol.global_position
	symbol.get_parent().add_child(empty.duplicate())
	var index = symbol.get_index()
	symbol.get_parent().move_child(symbol.get_parent().get_children()[-1], index)
	symbol.get_parent().remove_child(symbol)
	symbol.queue_free()
	var symbol_to_destroy
	for item in inventory.keys():
		if item.get("symbol_name") == symbol.get("symbol_name"):
			symbol_to_destroy = item
	inventory[symbol_to_destroy] -= 1
	var inv_sum = 0
	for item in inventory.keys():
		inv_sum += int(inventory[item])
	if inv_sum < 20:
		inventory[empty] += 1
	update_inventory_display()
func _on_spin_button_pressed():
	Globals.camera.shake(0.1, 1.5)
	lock_buttons("lock")
	reset_damage()
	set_inventory_storage()
	sounds_reset_pitch()
	spin_slots()
	await animation.animation_finished
	buff_strength()
	calculate_symbols()
	await delayafter_calcdone.timeout
	destroy_symbols()
	if enemy.get("current_health") > 0:
		if meleedamage > 0 or rangeddamage > 0 or magicdamage > 0:
			deal_damage()
			await dealdmg_timer.timeout
	if enemy.get("current_health") > 0:
		first_spin = false
		if get_node("Enemy/StatusEffectsEnemy").get_child_count() > 0:
			trigger_enemy_statuses()
			await statusdone_time.timeout
	if enemy.get("current_health") > 0:
		enemy_attack()
		await delayafterattack.timeout
	if enemy.get("current_health") > 0:
		if $Icons/StatusEffectsPlayer.get_child_count() > 0:
			trigger_player_statuses()
			await statusdone_time.timeout
	if enemy.get("current_health") <= 0:
		enemy_zero_hp()
	if current_health <= 0:
		game_over()
	if enemy.get("current_health") > 0:
		enemy_calc_intent()
		lock_buttons("unlock")
	
	if auto_spin == true and current_health > 0 and enemy.get("current_health") > 0:
		_on_spin_button_pressed()
	
func enemy_zero_hp():
	if first_spin == true: Globals.achievement_one_shot = true
	enemy.play("Die")
	alaric_heal()
	jango_heal()
	on_death_trigger()
	runes_cooldown_combat()
	await enemy.animation_finished
	if final_boss == false:
		for x in range(floor(randi_range((10+stage*3)*gold_multiplier*elite_gold_multiplier*boss_gold_multiplier, (15+stage*3)*gold_multiplier*elite_gold_multiplier*boss_gold_multiplier))):
			gold_collect()
		await $PlayerUITOP/gold_counter/gold_collect_timer.timeout
		clear_statuses_on_player()
		select_symbol()
	if final_boss == true:
		victory()	
func update_inventory_display():
	for child in invitems.get_children():
		invitems.remove_child(child)
		child.queue_free()
	for key in inventory:
		if inventory[key] != 0:
			invitems.add_child(key.duplicate())
			var last_added = invitems.get_children().back()
			last_added.add_child(symbolcounttext.instantiate())
			var sprite2d = last_added.get_child(0) 
			sprite2d.set_scale(Vector2(3,3))
			if sprite2d.get_child_count() > 0: sprite2d.get_child(0).visible = false
			last_added.get_children().back().text = str(inventory[key])
	var item_count = 0
	for key in inventory:
		item_count += int(inventory[key])
	item_count -= int(inventory[empty])
	inventory_text.text = tr("INVENTORY_TEXT") + " [" + str(item_count) + "]"
	check_for_top_hat()
func set_inventory_storage():
	for column in columns:
		for child in column.get_children():
			child.reparent(invstorage)
	for key in inventory:
		var item_count = 0
		for item in invstorage.get_children():
			if item.get("symbol_name") == key.get("symbol_name"):
				item_count+=1
		while item_count < inventory[key]:
			var child = key.duplicate()
			invstorage.add_child(child)
			if child.get_child_count() > 1: child.remove_child(child.get_children().back())
			if child.get("symbol_name"): child.get_child(0).set_scale(Vector2(5,5))
			item_count+=1
		while item_count > inventory[key]:
			var matching_name_list=[]
			for item in invstorage.get_children():
				if item.get("symbol_name") == key.get("symbol_name"):
					matching_name_list.append(item)
			invstorage.remove_child(matching_name_list.pick_random())
			item_count-=1
	for column in columns:
		for x in range(4):
			invstorage.get_children().pick_random().reparent(column)
			
func spin_slots():
	for column in columns:
		for child in column.get_children():
			child.reparent(invstorage)
			for modifier in get_tree().get_nodes_in_group("modifier"):
				modifier.queue_free()
				var modifier_parent = modifier.get_parent()
				modifier_parent.remove_child(modifier)
	for column in columns:
		for x in range(4):
			var random_item = invstorage.get_children().pick_random()
			if random_item.get("modifier") != null: random_item.set("modifier", 0)
			if random_item.get("cooldown") != null: random_item.set("cooldown", random_item.get("cooldown") - 1)
			if random_item.get("axe_one_time_trigger") != null: random_item.set("axe_one_time_trigger", false)
			random_item.get_child(0).self_modulate.g = 1
			random_item.get_child(0).self_modulate.r = 1
			random_item.get_child(0).self_modulate.b = 1
			random_item.reparent(column)
			
		if column.name == "Column1":
			for z in range(2):
				for child in column.get_children():
					column.add_child(child.duplicate())
		if column.name == "Column2":
			for z in range(3):
				for child in column.get_children():
					if column.get_child_count() < 20:
						column.add_child(child.duplicate())
		if column.name == "Column3":
			for z in range(3):
				for child in column.get_children():
					column.add_child(child.duplicate())
		if column.name == "Column4":
			for z in range(3):
				for child in column.get_children():
					column.add_child(child.duplicate())
		if column.name == "Column5":
			for z in range(3):
				for child in column.get_children():
					column.add_child(child.duplicate())
	for item in invstorage.get_children():
		item.position = Vector2(-10000, -10000)
	animation.play("Spin")
	await animation.animation_finished
	for column in columns:
		while column.get_child_count() > 4:
			column.remove_child(column.get_child(-1))
func calculate_symbols():
	var priority_list: Array = []
	var priority_list_effect: Array = []
	stack_items_in_inventory()
	for column in columns:
		for child in column.get_children():
			if child.has_method("effect"):
				if priority_list_effect.has(int(child.get("effect_priority"))):
					pass
				else:
					priority_list_effect.append(int(child.get("effect_priority")))
			priority_list_effect.sort()
	while not priority_list_effect.is_empty():
		for column in columns:
			for child in column.get_children():
				if child.get("effect_priority") != null and child.get("effect_priority") == priority_list_effect[0] and child.has_method("effect"):
					child.effect()
					calc_sound.play()
					calc_sound.pitch_scale += 0.05
		delayafter_priodone.start()
		await delayafter_priodone.timeout
		priority_list_effect.pop_front()
		delayafter_calcdone.start()
	
	debuff_shock()
	alaric_armor()
	if enemy.get("current_health") > 0:
		for column in columns:
			for child in column.get_children():
				if child.has_method("calculate"):
					#generate an array of all priorities on grid
					if priority_list.has(int(child.get("calc_priority"))):
						pass
					else:
						priority_list.append(int(child.get("calc_priority")))
						priority_list.sort()
		delayafter_priodone.start()
		await delayafter_priodone.timeout
		while not priority_list.is_empty():
			for column in columns:
				for child in column.get_children():
					if child.get("calc_priority") == priority_list[0] and child.has_method("calculate"):
						var calc_value = child.calculate()
						if calc_value > 0:
							var damage = damagetext.instantiate()
							damage.text = str(calc_value)
							child.add_child(damage)
							calc_sound.play()
							calc_sound.pitch_scale += 0.05
							damage.global_position = child.global_position - Vector2(70,22)
			delayafter_priodone.start()
			await delayafter_priodone.timeout
			priority_list.pop_front()
			delayafter_calcdone.start()
func destroy_symbols():
		for column in columns:
			for child in column.get_children():
				if child.has_method("destroy"):
					child.destroy()
					update_inventory_display()

func select_symbol():
	animation.play("show_symbolselect")
	option_list.clear()
	var chances 
	var key = symbol_chances.keys()[stage-1]
	#loot regular table (killing monsters)
	chances = symbol_chances[key]
	if boss_encounter == true:
		chances = Globals.rune_chances_shop[key]
	elif elite_encounter == true and stage < 5:
		key = symbol_chances.keys()[stage]
		chances = symbol_chances[key]
		
		
		
	#loot table for chests
	if $Chest.visible == true:
		key = symbol_chances_chest.keys()[loot_rarity_in_chest]
		chances = symbol_chances_chest[key]
	
	# 生成物品
	var has_duplicate = true
	while has_duplicate == true:
		for option in optionnumber_list:
			var rarity_chance = randf_range(0.01, 100.00)
			var damage_type_icon = option.get_node("Value/Sprite2D")
			# 根据几率生成物品
			if rarity_chance <= chances[0]:
				pickrandom = common_symbols.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1]) and rarity_chance > chances[0]:
				pickrandom = uncommon_symbols.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1] + chances[2]) and rarity_chance > (chances[0] + chances[1]):
				pickrandom = rare_symbols.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1] + chances[2] + chances[3]) and rarity_chance > (chances[0] + chances[1] + chances[2]):
				pickrandom = epic_symbols.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1] + chances[2] + chances[3] + chances[4]) and rarity_chance > (chances[0] + chances[1] + chances[2] + chances[3]):
				pickrandom = legendary_symbols.pick_random().duplicate()
			# 设置物品名称、稀有度、描述、数值、图标
			option.get_node("Name").text = pickrandom.get("symbol_name")
			option.get_node("Rarity").text = pickrandom.get("rarity")
			option.get_node("Desc").text = pickrandom.get("desc")
			option.get_node("Value").text = str(pickrandom.get("value"))
			option.get_node("Sprite2D").texture = pickrandom.get_child(0).texture
				
			option_list.append(pickrandom) 
			
			if option.get_node("Value").text == str(0):
				option.get_node("Value").text = ""
				option.get_node("Value").position = Vector2(150, 137)
			if int(option.get_node("Value").text) > 0:
				option.get_node("Value").position = Vector2(132, 137)
				
		
			var raritytext = option.get_node("Rarity")
			if raritytext.text == tr("COMMON_TEXT"):
				raritytext.label_settings.set_font_color("ababab")
			if raritytext.text == tr("UNCOMMON_TEXT"):
				raritytext.label_settings.set_font_color("4c9644")
			if raritytext.text == tr("RARE_TEXT"):
				raritytext.label_settings.set_font_color("5d8bf7")
			if raritytext.text == tr("EPIC_TEXT"):
				raritytext.label_settings.set_font_color("9050d8")
			if raritytext.text == tr("LEGENDARY_TEXT"):
				raritytext.label_settings.set_font_color("f68f37")
			if raritytext.text == tr("UNIQUE_TEXT"):
				raritytext.label_settings.set_font_color("f29e77")

			
			if pickrandom.get("weapon_type") == "Melee":
				damage_type_icon.set_texture(load("res://Textures/misc_textures/damageicon.png"))
			if pickrandom.get("weapon_type") == "Ranged":
				damage_type_icon.set_texture(load("res://Textures/misc_textures/rangeddamageicon.png"))  
			if pickrandom.get("weapon_type") == "Magic":
				damage_type_icon.set_texture(load("res://Textures/misc_textures/magicdamageicon.png")) 
			if pickrandom.get("weapon_type") == "Armor":
				damage_type_icon.set_texture(load("res://Textures/misc_textures/armoricon.png"))
			if pickrandom.get("weapon_type") == "Misc":
				damage_type_icon.set_texture(load("res://Textures/misc_textures/miscicon.png"))
				
			if option_list.size() == 3:
				if option_list[0].get("symbol_name") == option_list[1].get("symbol_name")\
				or option_list[0].get("symbol_name") == option_list[2].get("symbol_name")\
				or option_list[1].get("symbol_name") == option_list[2].get("symbol_name"):
					has_duplicate = true
					option_list.clear()
				else:
					has_duplicate = false
	await $AnimationPlayer.animation_finished
	lock_buttons("unlock")
	$Tooltip.visible = false
func _on_option_1_pressed():
	print("Added " + str(option_list[0]) + " to inventory")
	$Sounds/Effects/button_click.play()
	symbol_select_menu.visible = false
	add_item(option_list[0])
	if corrupted_elite_encounter == false:
		$MapScreen.animation.play("map_show")
		$Map_button.visible = false
		$AutoSpin.visible = false
		$Gamespeed.visible = false
		map_open_sfx.play()
		$Chest/GPUParticles2D2.emitting = false
		$Chest/GPUParticles2D3.emitting = false
		elite_encounter = false
	elif corrupted_elite_encounter == true:
		select_rune()
func _on_option_2_pressed():
	print("Added " + str(option_list[1]) + " to inventory")
	$Sounds/Effects/button_click.play()
	symbol_select_menu.visible = false
	add_item(option_list[1])
	if corrupted_elite_encounter == false:
		$MapScreen.animation.play("map_show")
		$Map_button.visible = false
		$AutoSpin.visible = false
		$Gamespeed.visible = false
		map_open_sfx.play()
		$Chest/GPUParticles2D2.emitting = false
		$Chest/GPUParticles2D3.emitting = false
		elite_encounter = false
	elif corrupted_elite_encounter == true:
		select_rune()
func _on_option_3_pressed():
	print("Added " + str(option_list[2]) + " to inventory")
	$Sounds/Effects/button_click.play()
	symbol_select_menu.visible = false
	add_item(option_list[2])
	if corrupted_elite_encounter == false:
		$MapScreen.animation.play("map_show")
		$Map_button.visible = false
		$AutoSpin.visible = false
		$Gamespeed.visible = false
		map_open_sfx.play()
		$Chest/GPUParticles2D2.emitting = false
		$Chest/GPUParticles2D3.emitting = false
		elite_encounter = false
	elif corrupted_elite_encounter == true:
		select_rune()
func _on_skip_pressed():
	print("Skipped item")
	$Sounds/Effects/button_click.play()
	symbol_select_menu.visible = false
	if corrupted_elite_encounter == false:
		$MapScreen.animation.play("map_show")
		$Map_button.visible = false
		$AutoSpin.visible = false
		$Gamespeed.visible = false
		map_open_sfx.play()
		$Chest/GPUParticles2D2.emitting = false
		$Chest/GPUParticles2D3.emitting = false
		elite_encounter = false
	elif corrupted_elite_encounter == true:
		select_rune()
func select_rune():
	animation.play("show_runeselect")
	option_list.clear()
	var chances 
	var key = rune_chances.keys()[stage-1]
	
	#loot regular table (killing monsters)
	chances = rune_chances[key]
	
	var has_duplicate = true
	while has_duplicate == true:
		for option in optionnumber_list_rune:
			var rarity_chance = randf_range(0.01, 100.00)
			if rarity_chance <= chances[0]:
				pickrandom = Globals.rare_runes.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1]) and rarity_chance > chances[0]:
				pickrandom = Globals.rare_runes.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1] + chances[2]) and rarity_chance > (chances[0] + chances[1]):
				pickrandom = Globals.rare_runes.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1] + chances[2] + chances[3]) and rarity_chance > (chances[0] + chances[1] + chances[2]):
				pickrandom = Globals.epic_runes.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1] + chances[2] + chances[3] + chances[4]) and rarity_chance > (chances[0] + chances[1] + chances[2] + chances[3]):
				pickrandom = Globals.legendary_runes.pick_random().duplicate()
			option.get_node("Name").text = pickrandom.get("rune_name")
			option.get_node("Rarity").text = pickrandom.get("rarity")
			option.get_node("Desc").text = pickrandom.get("desc")
			option.get_node("Cooldown").text = pickrandom.get("desc_cooldown")
			option.get_node("Sprite2D").texture = pickrandom.get_child(0).texture
				
			option_list.append(pickrandom) 
				
		
			var raritytext = option.get_node("Rarity")
			if raritytext.text == tr("RARE_TEXT"):
				raritytext.label_settings.set_font_color("5d8bf7")
			if raritytext.text == tr("EPIC_TEXT"):
				raritytext.label_settings.set_font_color("9050d8")
			if raritytext.text == tr("LEGENDARY_TEXT"):
				raritytext.label_settings.set_font_color("f68f37")
			if raritytext.text == tr("UNIQUE_TEXT"):
				raritytext.label_settings.set_font_color("f29e77")
				
			if TranslationServer.get_locale().begins_with("ru"):
				if raritytext.text == tr("RARE_TEXT"):
					raritytext.text = tr("RARE_RUNE_TEXT")
				if raritytext.text == tr("EPIC_TEXT"):
					raritytext.text = tr("EPIC_RUNE_TEXT")
				if raritytext.text == tr("LEGENDARY_TEXT"):
					raritytext.text = tr("LEGENDARY_RUNE_TEXT")
				if raritytext.text == tr("UNIQUE_TEXT"):
					raritytext.text = tr("UNIQUE_RUNE_TEXT")

				
			if option_list.size() == 2:
				if option_list[0].get("rune_name") == option_list[1].get("rune_name"):
					has_duplicate = true
					option_list.clear()
				else:
					has_duplicate = false
					
		await $AnimationPlayer.animation_finished
		lock_buttons("unlock")
func _on_option_1_rune_pressed():
	print("Added rune " + str(option_list[0]))
	$Sounds/Effects/button_click.play()
	if $PlayerUITOP/Runes/RunesSlots/RuneSlot1/DummyContainer.get_child_count() == 0 or $PlayerUITOP/Runes/RunesSlots/RuneSlot2/DummyContainer.get_child_count() == 0 or $PlayerUITOP/Runes/RunesSlots/RuneSlot3/DummyContainer.get_child_count() == 0:
		add_rune(option_list[0].duplicate())
		$RuneSelect.visible = false
		$MapScreen.animation.play("map_show")
		$Map_button.visible = false
		$AutoSpin.visible = false
		$Gamespeed.visible = false
		map_open_sfx.play()
		$Chest/GPUParticles2D2.emitting = false
		$Chest/GPUParticles2D3.emitting = false
		elite_encounter = false
		corrupted_elite_encounter = false
		$PlayerUITOP/Runes.z_index = 0
		$RuneTooltip.z_index = 0
	else:
		$PlayerUITOP/Runes.z_index = 1
		$RuneTooltip.z_index = 1
		var rune_missing_text = preload("res://Misc/runemissing.tscn")
		add_child(rune_missing_text.instantiate())
func _on_option_2_rune_pressed():
	print("Added rune " + str(option_list[1]))
	$Sounds/Effects/button_click.play()
	if $PlayerUITOP/Runes/RunesSlots/RuneSlot1/DummyContainer.get_child_count() == 0 or $PlayerUITOP/Runes/RunesSlots/RuneSlot2/DummyContainer.get_child_count() == 0 or $PlayerUITOP/Runes/RunesSlots/RuneSlot3/DummyContainer.get_child_count() == 0:
		$RuneSelect.visible = false
		add_rune(option_list[1].duplicate())
		$MapScreen.animation.play("map_show")
		$Map_button.visible = false
		$AutoSpin.visible = false
		$Gamespeed.visible = false
		map_open_sfx.play()
		$Chest/GPUParticles2D2.emitting = false
		$Chest/GPUParticles2D3.emitting = false
		elite_encounter = false
		corrupted_elite_encounter = false
		$PlayerUITOP/Runes.z_index = 0
		$RuneTooltip.z_index = 0
	else:
		$PlayerUITOP/Runes.z_index = 1
		$RuneTooltip.z_index = 1
		var rune_missing_text = preload("res://Misc/runemissing.tscn")
		add_child(rune_missing_text.instantiate())
func _on_skip_rune_pressed():
	print("Skipped rune " + str(option_list[0]))
	$Sounds/Effects/button_click.play()
	$RuneSelect.visible = false
	$MapScreen.animation.play("map_show")
	$Map_button.visible = false
	$AutoSpin.visible = false
	$Gamespeed.visible = false
	map_open_sfx.play()
	$Chest/GPUParticles2D2.emitting = false
	$Chest/GPUParticles2D3.emitting = false
	elite_encounter = false
	corrupted_elite_encounter = false
	$PlayerUITOP/Runes.z_index = 0
	$RuneTooltip.z_index = 0
func _on_reroll_button_rune_pressed():
	$Sounds/Effects/button_click.play()
	if reroll_count > 0:
		reroll_count -= 1
		select_rune()
	
	
func game_over():
	if Globals.selected_character == "alaric" and Globals.selected_passive == 3 and alaric_revive_used == false:
		alaric_revive()
	else:
		set_statistics()
		calc_exp()
		animation.play("game_over")
		Globals.unlock_achiev_total_defeated += 1
		
func victory():
	set_statistics()
	calc_exp()
	unlock_curse()
	if Globals.demo == false:
		animation.play("victory")
	elif Globals.demo == true:
		$AnimationPlayer.play("victory_demo")
	
	if Globals.curse_level == 1:
		Globals.achievement_curse1 = true
	if Globals.curse_level == 2:
		Globals.achievement_curse2 = true
	if Globals.curse_level == 3:
		Globals.achievement_curse3 = true
	if Globals.curse_level == 4:
		Globals.achievement_curse4 = true
		
	if Globals.curse_level >= 5 and Globals.selected_character == "alaric":
		Globals.achievement_curse_alaric = true
	if Globals.curse_level >= 5 and Globals.selected_character == "elaine":
		Globals.achievement_curse_elaine = true
	if Globals.curse_level >= 5 and Globals.selected_character == "baldwin":
		Globals.achievement_curse_baldwin = true
	if Globals.curse_level >= 5 and Globals.selected_character == "jango":
		Globals.achievement_curse_jango = true
		
	if Globals.curse_level >= 5 and top_hat_found == true:
		Globals.achievement_top_hat = true
func _on_retry_pressed():
	Globals.retry_pressed = true
	get_tree().change_scene_to_file("res://Misc/main_menu.tscn")
	
func starter_inventory():
	inventory[empty] = 15
	if Globals.selected_character == "alaric":
		inventory[load("res://Symbols/Unique_symbols/alaricssword.tscn").instantiate()] = 1
		inventory[load("uid://0oseuue3216x").instantiate()] = 1
		inventory[load("res://Symbols/Magic_Symbols/apprenticestaff.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Magic_Symbols/manaring.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Armor_Symbols/smallbuckler.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Misc_Symbols/whitebread.tscn").instantiate()] = 1
	if Globals.selected_character == "elaine":
		inventory[load("res://Symbols/Unique_symbols/elainedagger.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Ranged_Symbols/shinobistar.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Ranged_Symbols/shinobikunai.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Armor_Symbols/linencap.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Misc_Symbols/redcherry.tscn").instantiate()] = 1
	if Globals.selected_character == "baldwin":
		inventory[load("res://Symbols/Unique_symbols/baldwinhelmet.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Melee_Symbols/woodenaxe.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Melee_Symbols/primalclub.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Magic_Symbols/burningstick.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Misc_Symbols/chickendrumstick.tscn").instantiate()] = 1
	if Globals.selected_character == "jango":
		inventory[load("res://Symbols/Unique_symbols/jangobelt.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Melee_Symbols/banditsword.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Ranged_Symbols/throwingknife.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Ranged_Symbols/poisonedknife.tscn").instantiate()] = 1
		inventory[load("res://Symbols/Armor_Symbols/leatherboot.tscn").instantiate()] = 1

func show_tooltip_inv():
	for item_type in get_tree().get_nodes_in_group("symbol"):
		if get_global_mouse_position().distance_to(item_type.global_position) < 30:
			hovered_item = item_type
	if hovered_item and hovered_item != null and get_global_mouse_position().distance_to(hovered_item.global_position) < 30:
		if hovered_item.get_parent() and hovered_item.name != "Empty" and hovered_item.get_parent().get_parent() and hovered_item.get_parent().get_parent().visible == true and $OptionsMenu.visible == false and $MapScreen.visible == false and $GameOver.visible == false and $Victory.visible == false and $SymbolSelect.visible == false and $RuneSelect.visible == false and $Adventure_Guide.visible == false and $InventoryScene.visible == false:
				tooltip.visible = true
				tooltip.global_position = hovered_item.global_position + Vector2(40, -120)
				tooltip.get_node("Name").text = hovered_item.get("symbol_name")
				tooltip.get_node("Rarity").text = hovered_item.get("rarity")
				tooltip.get_node("Desc").text = hovered_item.get("desc")
				tooltip.get_node("Value").text = str(hovered_item.get("value"))
				if hovered_item.has_node("Sprite2D"):
					tooltip.get_node("Sprite2D").texture = hovered_item.get_child(0).texture

				var raritytext = tooltip.get_node("Rarity")
				if raritytext.text == tr("COMMON_TEXT"):
					raritytext.label_settings.set_font_color("ababab")
				if raritytext.text == tr("UNCOMMON_TEXT"):
					raritytext.label_settings.set_font_color("4c9644")
				if raritytext.text == tr("RARE_TEXT"):
					raritytext.label_settings.set_font_color("5d8bf7")
				if raritytext.text == tr("EPIC_TEXT"):
					raritytext.label_settings.set_font_color("9050d8")
				if raritytext.text == tr("LEGENDARY_TEXT"):
					raritytext.label_settings.set_font_color("f68f37")
				if raritytext.text == tr("UNIQUE_TEXT"):
					raritytext.label_settings.set_font_color("f29e77")
					
				if tooltip.get_node("Value").text == str(0):
					tooltip.get_node("Value").text = ""
					tooltip.get_node("Value").position = Vector2(144, 138)
				if int(tooltip.get_node("Value").text) > 0:
					tooltip.get_node("Value").position = Vector2(126, 138)
					
				var damage_type_icon = tooltip.get_node("Value/Sprite2D")
				if hovered_item.get("weapon_type") == "Melee":
					damage_type_icon.set_texture(load("res://Textures/misc_textures/damageicon.png"))
				if hovered_item.get("weapon_type") == "Ranged":
					damage_type_icon.set_texture(load("res://Textures/misc_textures/rangeddamageicon.png"))  
				if hovered_item.get("weapon_type") == "Magic":
					damage_type_icon.set_texture(load("res://Textures/misc_textures/magicdamageicon.png")) 
				if hovered_item.get("weapon_type") == "Armor":
					damage_type_icon.set_texture(load("res://Textures/misc_textures/armoricon.png"))
				if hovered_item.get("weapon_type") == "Misc":
					damage_type_icon.set_texture(load("res://Textures/misc_textures/miscicon.png"))
	else:
		tooltip.visible = false
		
	if $SymbolSelect.visible == true:
		tooltip.visible = false
		
func show_tooltip_status():
	for status_type in get_tree().get_nodes_in_group("status"):
		if get_global_mouse_position().distance_to(status_type.global_position) < 16:
			hovered_status = status_type
	if hovered_status and hovered_status != null:
		if hovered_status.name != "Empty"  and get_global_mouse_position().distance_to(hovered_status.global_position) < 16:
			status_tooltip.visible = true
		
			if hovered_status.is_in_group("passive"):
				status_tooltip.global_position = hovered_status.global_position + Vector2(20, 0)
			else:
				status_tooltip.global_position = hovered_status.global_position + Vector2(-125, -160)
				
			status_tooltip.get_node("Name").text = hovered_status.get("status_name")
			status_tooltip.get_node("Desc").text = hovered_status.get("desc")
			
			if hovered_status.is_in_group("passive"):
				status_tooltip.get_node("Sprite2D").texture = hovered_status.texture
			else:
				status_tooltip.get_node("Sprite2D").texture = hovered_status.get_child(0).texture
				
			status_tooltip.get_node("Sprite2D").scale = Vector2(2.5, 2.5)
		else:
			status_tooltip.visible = false

func show_tooltip_rune():
	for rune in get_tree().get_nodes_in_group("rune"):
		if get_global_mouse_position().distance_to(rune.global_position) < 27:
			hovered_rune = rune
	if hovered_rune and hovered_rune != null and $SymbolSelect.visible == false:
		if get_global_mouse_position().distance_to(hovered_rune.global_position) < 27:
			
			if hovered_rune.get_parent().get_parent().get_parent().get_parent().get_parent().name == "PlayerUITOP" and $PlayerUITOP/Runes.z_index == 0:
				$RuneTooltip.z_index = 0
			else: $RuneTooltip.z_index = 1
			$RuneTooltip.visible = true
			$RuneTooltip.global_position = hovered_rune.global_position + Vector2(-140, 30)	
			$RuneTooltip/Name.text = hovered_rune.get("rune_name")
			$RuneTooltip/Rarity.text = hovered_rune.get("rarity")
			$RuneTooltip/Desc.text = hovered_rune.get("desc")
			$RuneTooltip/Sprite2D.texture = hovered_rune.get_child(0).texture
			$RuneTooltip/Cooldown.text = hovered_rune.get("desc_cooldown")
			
			var raritytext = $RuneTooltip/Rarity
			
			
				
			if raritytext.text == tr("RARE_TEXT"):
				raritytext.set("theme_override_colors/font_color","5d8bf7")
			if raritytext.text == tr("EPIC_TEXT"):
				raritytext.set("theme_override_colors/font_color","9050d8")
			if raritytext.text == tr("LEGENDARY_TEXT"):
				raritytext.set("theme_override_colors/font_color","f68f37")
			if raritytext.text == tr("UNIQUE_TEXT"):
				raritytext.set("theme_override_colors/font_color","f29e77")
				
				
			if TranslationServer.get_locale().begins_with("ru"):
				if raritytext.text == tr("RARE_TEXT"):
					$RuneTooltip/Rarity.text = tr("RARE_RUNE_TEXT")
				if raritytext.text == tr("EPIC_TEXT"):
					$RuneTooltip/Rarity.text = tr("EPIC_RUNE_TEXT")
				if raritytext.text == tr("LEGENDARY_TEXT"):
					$RuneTooltip/Rarity.text = tr("LEGENDARY_RUNE_TEXT")
				if raritytext.text == tr("UNIQUE_TEXT"):
					$RuneTooltip/Rarity.text = tr("UNIQUE_RUNE_TEXT")
		else:
			hovered_rune = null
			$RuneTooltip.visible = false
			
			
		
		for rune in get_tree().get_nodes_in_group("rune"):
			if get_global_mouse_position().distance_to(rune.global_position) < 27 and rune.get("cooldown") <= 0:
				if rune.scale <= Vector2(1.15, 1.15) and spin_button.disabled == false:
					if $Runes.get_current_animation() != "rune_use1" and $Runes.get_current_animation() != "rune_use2" and $Runes.get_current_animation() != "rune_use3":
						var tween = create_tween()
						tween.tween_property(rune, "scale", rune.scale*1.15, 0.15)
			elif get_global_mouse_position().distance_to(rune.global_position) > 27 or rune.get("cooldown") > 0:
				if $Runes.get_current_animation() != "rune_use1" and $Runes.get_current_animation() != "rune_use2" and $Runes.get_current_animation() != "rune_use3":
					var tween = create_tween()
					tween.tween_property(rune, "scale", Vector2(1,1), 0.1)
		for rune in get_tree().get_nodes_in_group("rune"):
			if get_global_mouse_position().distance_to(rune.global_position) > 27:
				rune.scale = Vector2(1,1)
func deal_damage():
	if meleedamage > 0 and enemy.get("current_health") > 0:
		dealdmg_timer.start()
		baldwin_damage_buff("melee")
		jango_ambush("melee")
		if Globals.selected_character == "jango" and Globals.selected_passive == 2 and jango_ambush_active == true:
			await animation.animation_finished
			dealdmg_timer.start()
		if Globals.selected_character == "baldwin" and current_health <= max_health*0.5 and Globals.selected_passive == 3: 
			await animation.animation_finished
			dealdmg_timer.start()
			
		for status in $Icons/StatusEffectsPlayer.get_children():
			if status.get("status_name") == tr("WEAKNESS_NAME"):
				debuff_weakness_player("melee")
				await animation.animation_finished
				dealdmg_timer.start()
				
		animation.play("deal_meleedmg")
		trigger_bleed_player()
		$Sounds/Effects/meleesfx.play()
		Globals.camera.shake(0.1, 1.5)
		await animation.animation_finished
		take_thorns_dmg_player()
		var particle_damage = deal_damage_particle.instantiate()
		enemy.get_parent().add_child(particle_damage)
		particle_damage.process_material.set_color("ff6e4a")
		particle_damage.amount = meleedamage
		animation.play("enemy_hurt")
		
		if enemy.get("armor") < meleedamage:
			var temp_meleedamage = meleedamage - enemy.get("armor")
			enemy.set("armor", 0)
			enemy.set("current_health", enemy.get("current_health") - temp_meleedamage)
		if enemy.get("armor") >= meleedamage:
			enemy.set("armor", enemy.get("armor") - meleedamage)
			
		await animation.animation_finished
	if rangeddamage > 0 and enemy.get("current_health") > 0:
		dealdmg_timer.start()
		baldwin_damage_buff("ranged")
		jango_ambush("ranged")
		if Globals.selected_character == "jango" and Globals.selected_passive == 2 and jango_ambush_active == true:
			await animation.animation_finished
			dealdmg_timer.start()
		if Globals.selected_character == "baldwin" and current_health <= max_health*0.5 and Globals.selected_passive == 3: 
			await animation.animation_finished
			dealdmg_timer.start()
			
		for status in $Icons/StatusEffectsPlayer.get_children():
			if status.get("status_name") == tr("WEAKNESS_NAME"):
				debuff_weakness_player("ranged")
				await animation.animation_finished
				dealdmg_timer.start()
		animation.play("deal_rangeddmg")
		trigger_bleed_player()
		$Sounds/Effects/rangedsfx.play()
		Globals.camera.shake(0.1, 1.5)
		await animation.animation_finished
		take_thorns_dmg_player()
		var particle_damage = deal_damage_particle.instantiate()
		enemy.get_parent().add_child(particle_damage)
		particle_damage.process_material.set_color("6ab675")
		particle_damage.amount = rangeddamage
		animation.play("enemy_hurt")
		
		if enemy.get("armor") < rangeddamage:
			var temp_rangeddamage = rangeddamage - enemy.get("armor")
			enemy.set("armor", 0)
			enemy.set("current_health", enemy.get("current_health") - temp_rangeddamage)
		if enemy.get("armor") >= rangeddamage:
			enemy.set("armor", enemy.get("armor") - rangeddamage)
			
		await animation.animation_finished
	if magicdamage > 0 and enemy.get("current_health") > 0:
		dealdmg_timer.start()
		baldwin_damage_buff("magic")
		jango_ambush("magic")
		if Globals.selected_character == "jango" and Globals.selected_passive == 2 and jango_ambush_active == true:
			await animation.animation_finished
			dealdmg_timer.start()
		if Globals.selected_character == "baldwin" and current_health <= max_health*0.5 and Globals.selected_passive == 3:
			await animation.animation_finished
			dealdmg_timer.start()
			
		for status in $Icons/StatusEffectsPlayer.get_children():
			if status.get("status_name") == tr("WEAKNESS_NAME"):
				debuff_weakness_player("magic")
				await animation.animation_finished
				dealdmg_timer.start()
		animation.play("deal_magicdmg")
		trigger_bleed_player()
		$Sounds/Effects/magicsfx.play()
		Globals.camera.shake(0.1, 1.5)
		await animation.animation_finished
		take_thorns_dmg_player()
		var particle_damage = deal_damage_particle.instantiate()
		enemy.get_parent().add_child(particle_damage)
		particle_damage.process_material.set_color("48aedd")
		particle_damage.amount = magicdamage
		animation.play("enemy_hurt")
		
		if enemy.get("armor") < magicdamage:
			var temp_magicdamage = magicdamage - enemy.get("armor")
			enemy.set("armor", 0)
			enemy.set("current_health", enemy.get("current_health") - temp_magicdamage)
		if enemy.get("armor") >= magicdamage:
			enemy.set("armor", enemy.get("armor") - magicdamage)
			
		await animation.animation_finished
	baldwin_lifesteal()
	jango_ambush_active = false
	
	for status in $Icons/StatusEffectsPlayer.get_children():
			if status.get("status_name") == tr("FRAIL_NAME"):
				debuff_frail_player()
				await animation.animation_finished
				dealdmg_timer.start()
				
				
	stat_strength_damage_dealt += meleedamage
	stat_agility_damage_dealt += rangeddamage
	stat_magic_damage_dealt += magicdamage
	stat_total_armor_gained += armor
	
	var total_damage = meleedamage + rangeddamage + magicdamage
	if total_damage > stat_highest_damage_dealt_in_spin: 
		stat_highest_damage_dealt_in_spin = total_damage
		Globals.unlock_highest_damage_dealt_in_spin = total_damage
		Globals.save()
func set_enemy_health():
	var enemyhealth = $Enemy/EnemyHP
	enemyhealth.max_value = enemy.get("max_health")
	enemyhealth.value = enemy.get("current_health")
	if enemy.get("current_health") > enemy.get("max_health"):
		enemy.set("current_health", enemy.get("max_health"))
		
	if enemy.get("armor") > 0:
		$Enemy/enemyarmor.visible = true
		$Enemy/enemyarmor/Label.text = str(enemy.get("armor"))
	if enemy.get("armor") <= 0:
		$Enemy/enemyarmor.visible = false
		
func set_new_enemy():
	var enemies_pool
	first_spin = true
	last_enemy = enemy
	reset_damage()
	alaric_strength()
	alaric_strength_revive()
	
	for status in get_node("Enemy/StatusEffectsEnemy").get_children():
		get_node("Enemy/StatusEffectsEnemy").remove_child(status)
		status.queue_free()
		
		
	if stage == 1 and stage_variant == 1:
		enemies_pool = Globals.stage1_enemies
	if stage == 1 and stage_variant == 2:
		enemies_pool = Globals.stage1_2_enemies
	if stage == 2:
		enemies_pool = Globals.stage2_enemies
	if stage == 3:
		enemies_pool = Globals.stage3_enemies
	if stage == 4:
		enemies_pool = Globals.stage4_enemies
	if stage == 5:
		enemies_pool = Globals.stage5_enemies
		
	if elite_encounter == true:
		$Enemy/eliteicon.visible = true
		$Enemy/corruptedeliteicon.visible = false
		jango_ambush_active = true
		if stage == 1 and stage_variant == 1:
			enemies_pool = Globals.stage1_elites
		if stage == 1 and stage_variant == 2:
			enemies_pool = Globals.stage1_2_elites
		if stage == 2:
			enemies_pool = Globals.stage2_elites
		if stage == 3:
			enemies_pool = Globals.stage3_elites
		if stage == 4:
			enemies_pool = Globals.stage4_elites
		if stage == 5:
			enemies_pool = Globals.stage5_elites
		
	var random_enemy = enemies_pool.pick_random().duplicate()
	while last_enemy.get("enemy_name") == random_enemy.get("enemy_name"):
		random_enemy = enemies_pool.pick_random().duplicate()
		
	if currentenemy.get_child_count() > 0:
		var child = currentenemy.get_child(0)
		currentenemy.remove_child(child)
		child.queue_free()
		
	currentenemy.add_child(random_enemy)
	enemy = currentenemy.get_child(0)
	
	#scaling
	if enemy.get("base_damage"): enemy.set("base_damage",enemy.get("base_damage") * damage_scaling)
	if enemy.get("base_armor_gain"): enemy.set("base_armor_gain",round(enemy.get("base_armor_gain") * damage_scaling))
	enemy.set("max_health", enemy.get("max_health") * health_scaling)
	if Globals.curse_level >= 1: enemy.set("max_health", enemy.get("max_health") * 1.2)
	enemy.set("current_health", enemy.get("max_health"))
	damage_scaling += damage_scale_speed
	health_scaling += health_scale_speed

	if elite_encounter == false:
		if Globals.curse_level >= 2: add_status_enemy(tr("RAGE_NAME"), 2)
		$Enemy/enemyname.modulate = "d4d5d5"
		$Enemy/eliteicon.visible = false
		$Enemy/corruptedeliteicon.visible = false
	$Enemy/enemyname.text = enemy.get("enemy_name")
	$Enemy/bossicon.visible = false
	enemy_calc_intent()
	animation.play("enemy_appear")
	
	$Enemy/Center.position.y = enemy.get("intent_pos_y")
	
		
	if enemy.get("fortified") == true:
		add_status_enemy(tr("FORTIFIED_NAME"), 1)
		
	if enemy.get("base_armor_gain"):
		dummy_base_armor_gain = enemy.get("base_armor_gain")
		
	if elite_encounter == true:
		jango_traps()
		
	if corrupted_elite_encounter == true:
		$Enemy/eliteicon.visible = false
		$Enemy/corruptedeliteicon.visible = true
		enemy.set("max_health", enemy.get("max_health") * 1.3)
		enemy.set("current_health", enemy.get("max_health"))
		enemy.set_self_modulate("ff87ff")
	elif corrupted_elite_encounter == false: 
		enemy.set_self_modulate("ffffff")
			
func set_boss():
	first_spin = true
	if currentenemy.get_child_count() > 0:
		var child = currentenemy.get_child(0)
		currentenemy.remove_child(child)
		child.queue_free()
		
	for status in get_node("Enemy/StatusEffectsEnemy").get_children():
		get_node("Enemy/StatusEffectsEnemy").remove_child(status)
		status.queue_free()
	
	reset_damage()
	alaric_strength()
	alaric_strength_revive()
	var boss_enemy
	if stage == 1 and stage_variant == 1:
		boss_enemy = load("res://Enemies/Bosses/forestguardian.tscn").instantiate()
	if stage == 1 and stage_variant == 2:
		boss_enemy = load("res://Enemies/Bosses/wererat.tscn").instantiate()
	if stage == 2 and stage_variant == 1:
		boss_enemy = load("res://Enemies/Bosses/shark.tscn").instantiate()
	if stage == 2 and stage_variant == 2:
		boss_enemy = load("res://Enemies/Bosses/naga.tscn").instantiate()
	if stage == 3 and stage_variant == 1:
		boss_enemy = load("res://Enemies/Bosses/desertdigger.tscn").instantiate()
	if stage == 3 and stage_variant == 2:
		boss_enemy = load("res://Enemies/Bosses/manta.tscn").instantiate()
	if stage == 4:
		boss_enemy = load("res://Enemies/Bosses/cacodemon.tscn").instantiate()
	if stage == 5:
		boss_enemy = load("res://Enemies/Bosses/dragon.tscn").instantiate()
		
	currentenemy.add_child(boss_enemy.duplicate())
	enemy = currentenemy.get_child(0)
	
	$Enemy/Center.position.y = enemy.get("intent_pos_y")
	
	$Enemy/bossicon.visible = true
	$Enemy/eliteicon.visible = false
	$Enemy/corruptedeliteicon.visible = false
	$Enemy/enemyname.modulate = "df0040"
	$Enemy/enemyname.text = enemy.get("enemy_name")
	enemy_calc_intent()
	animation.play("enemy_appear")
		
	if enemy.get("fortified") == true:
		add_status_enemy(tr("FORTIFIED_NAME"), 1)
		
	if enemy.get("base_armor_gain"):
		dummy_base_armor_gain = enemy.get("base_armor_gain")
		
	jango_traps()
	
	
	if Globals.curse_level >= 5: 
		enemy.set("max_health", enemy.get("max_health") * 1.25)
		enemy.set("current_health", enemy.get("max_health"))
		enemy.set("base_damage", enemy.get("base_damage") * 1)
		enemy.set("base_armor_gain", enemy.get("base_armor_gain") * 1.25)
		
func enemy_attack():
	#damage deal on player
	if enemy.get("attacking") == true:
		var damage = enemy.get("damage")
		enemy.attack_anim()
		await enemy.animation_finished
		take_thorns_dmg_enemy()
		trigger_bleed_enemy()
		trigger_vampirism_enemy()
		delayafterattack.start()
		
		stat_total_damage_taken += damage
		
		if armor >= damage and damage > 0:
			animation.play("damage_take_armor")
			$Sounds/Effects/armorblocksfx.play()
		while armor > 0 and damage > 0:
			set("armor", Globals.game.get("armor") - 1)
			damage -= 1
		if damage > 0:
			set("current_health", get("current_health") - damage)
			$Sounds/Effects/playertakedamagesfx.play()
			animation.play("damage_take_health")
			
		await get_tree().create_timer(0.5).timeout
	#armor gain for the enemy
	if enemy.get("blocking") == true:
		delayafterattack.start()
		if enemy.get("armor") <= 0:
			enemy.set("armor", enemy.get("armor") + enemy.get("base_armor_gain"))
		enemy_block_anim()
		await get_tree().create_timer(0.3).timeout
		trigger_bleed_enemy()
		
	#buff gain for the enemy
	if enemy.get("buffing") == true:
		delayafterattack.start()
		add_status_enemy(enemy.get("buff_type"), enemy.get("buff_amount"))
		#proc animation for the buff
		var last_added_buff
		for status in $Enemy/StatusEffectsEnemy.get_children():
			if status.get("status_name") == enemy.get("buff_type"): last_added_buff = status
		last_added_buff.enemy_buff_anim()
		await get_tree().create_timer(0.3).timeout
		trigger_bleed_enemy()
		
	if enemy.get("debuffing") == true:
		delayafterattack.start()
		add_status_player(enemy.get("debuff_type"), enemy.get("debuff_amount"))
		var last_added_debuff
		for status in $Icons/StatusEffectsPlayer.get_children():
			if status.get("status_name") == enemy.get("debuff_type"): last_added_debuff = status
		last_added_debuff.enemy_debuff_anim()
		baldwin_strength_for_debuff()
		await get_tree().create_timer(0.3).timeout
		trigger_bleed_enemy()
		
	if enemy.get("attacking") == false and enemy.get("blocking") == false and enemy.get("buffing") == false and enemy.get("debuffing") == false:
		if enemy.has_method("special_action"):
			delayafterattack.start()
			enemy.special_action()
func enemy_calc_intent():
	
	var attack_intent = load("res://Misc/attack_intent.tscn").instantiate()
	var armor_intent = load("res://Misc/armor_intent.tscn").instantiate()
	var buff_intent = load("res://Misc/buff_intent.tscn").instantiate()
	var debuff_intent = load("res://Misc/debuff_intent.tscn").instantiate()
	var unknown_intent = load("res://Misc/unknown_intent.tscn").instantiate()
	
	var tween = create_tween()
	tween.tween_property(enemy_intents, "modulate", Color(1,1,1,0), 0.1)
	tween.chain().tween_property(enemy_intents, "modulate", Color(1,1,1,0), 0.2)
	await tween.finished
	
	#clear past intent
	for child in enemy_intents.get_children():
		enemy_intents.remove_child(child)
		child.queue_free()
	#create new intent
	if enemy.get("calc_intent"): enemy.calc_intent()
	debuff_weakness_enemy()
	if enemy.get("attacking") == true:
		attack_intent.set("value", enemy.get("damage"))
		enemy_intents.add_child(attack_intent)
	debuff_frail_enemy()
	if enemy.get("blocking") == true:
		armor_intent.set("value", enemy.get("base_armor_gain"))
		enemy_intents.add_child(armor_intent)
	if enemy.get("buffing") == true:
		buff_intent.set("value", enemy.get("buff_amount"))
		buff_intent.set("buff_type", enemy.get("buff_type"))
		enemy_intents.add_child(buff_intent)
	if enemy.get("debuffing") == true:
		debuff_intent.set("value", enemy.get("debuff_amount"))
		debuff_intent.set("debuff_type", enemy.get("debuff_type"))
		enemy_intents.add_child(debuff_intent)
		
	if enemy.get("attacking") == false and enemy.get("blocking") == false and enemy.get("buffing") == false and enemy.get("debuffing") == false:
		enemy_intents.add_child(unknown_intent)
		
		
	var tween2 = create_tween()
	tween2.tween_property(enemy_intents, "modulate", Color(1,1,1,1), 0.1)
	
func reset_damage():
	meleedamage = 0
	rangeddamage = 0
	magicdamage = 0
	current_mana += 1
	
	var fortified:bool = false
	for status in $Icons/StatusEffectsPlayer.get_children():
		if status.get("status_name") == tr("FORTIFIED_NAME"):
			fortified = true
	if fortified == false: armor = 0
	elif fortified == true: armor = round(armor/2)
	
		
	if enemy and enemy.get("fortified") and enemy.get("fortified") == false:
		enemy.set("armor", 0)
		
func set_player_health_mana():
	var health = $PlayerUITOP/HpBar
	var health_inv = $InventoryScene/HpBar
	
	health.max_value = max_health
	health_inv.max_value = max_health
	
	if $PlayerUITOP/HpBar.get("heal_timer").time_left == 0:
		health.value = current_health
		health_inv.value = current_health
	
	if current_health > max_health:
		current_health = max_health
	
	var mana = $PlayerUITOP/ManaBar
	var mana_inv = $InventoryScene/ManaBar
	mana.max_value = max_mana
	mana.value = current_mana
	mana_inv.max_value = max_mana
	mana_inv.value = current_mana
	if current_mana > max_mana:
		current_mana = max_mana
		
	if armor < 0:
		armor = 0
func _on_remove_symbol_button_pressed():
	$Sounds/Effects/button_click.play()
	if $PlayerUI/Inventory/BG.visible == false:
		animation.play("remove_menu_show")
		Globals.camera.shake(0.15, 3)
		$PlayerUI/SpinButton.disabled = true
		$AutoSpin.disabled = true
		$Gamespeed.disabled = true
		$Leave_shop.disabled = true
		$Map_button.disabled = true
		$Options.disabled = true
		$GuideButton.disabled = true
		$BackpackButton.disabled = true
		
	if $PlayerUI/Inventory/BG.visible == true:
		animation.play("remove_menu_hide")
		Globals.camera.shake(0.15, 3)
		$PlayerUI/SpinButton.disabled = false
		$AutoSpin.disabled = false
		$Gamespeed.disabled = false
		$Leave_shop.disabled = false
		$Map_button.disabled = false
		$Options.disabled = false
		$GuideButton.disabled = false
		$BackpackButton.disabled = false

func _input(event):
	if event.is_action_pressed("left_click"):
		if $AnimationPlayer.is_playing() == false and $PlayerUI/Inventory/BG.visible == true and get_node("Tooltip").visible == true and hovered_item in invitems.get_children() :
			if symbol_removal_count > 0:
				symbol_removal_count -= 1
				var selected_item
				for item in inventory.keys():
					if hovered_item.get("symbol_name") == item.get("symbol_name"):
						selected_item = item
				if selected_item.has_method("on_remove"): selected_item.on_remove()
				
				inventory[selected_item] -= 1
				var inv_sum = 0
				for item in inventory.keys():
					inv_sum += int(inventory[item])
				if inv_sum < 20:
					inventory[empty] += 1
				update_inventory_display()
	if event.is_action_pressed("space"):
		if get_node("PlayerUI/SpinButton").disabled == false:
			if $OptionsMenu.visible == false and $MapScreen.visible == false and $GameOver.visible == false and $Victory.visible == false and $SymbolSelect.visible == false and $RuneSelect.visible == false and $Adventure_Guide.visible == false and $InventoryScene.visible == false and $Campfire.visible == false and $Shop.visible == false and $Chest.visible == false:
				_on_spin_button_pressed()
		
		
	if event.is_action_pressed("left_click") and $Shop.visible == true:
		shop_buy()
	if event.is_action_pressed("left_click") and hovered_rune != null and hovered_rune.get_parent().get_parent().get_parent().get_parent().get_parent().name == "PlayerUITOP":
		if not $Runes.is_playing() and $SymbolSelect.visible == false and $RuneSelect.visible == false and $OptionsMenu.visible == false and $MapScreen.visible == false:
			if spin_button.disabled == false and $Shop.visible == false:
				hovered_rune.use_rune()
			elif hovered_rune.get("rune_name") == tr("SUPERIOR_RUNE_OF_WEALTH_NAME") or hovered_rune.get("rune_name") == tr("MAJOR_RUNE_OF_WEALTH_NAME") or hovered_rune.get("rune_name") == tr("MINOR_RUNE_OF_WEALTH_NAME"):
				if hovered_rune.get_parent() != $Shop/Shop_Items/Runes/GridContainer:
					hovered_rune.use_rune()
	if event.is_action_pressed("right_click") and hovered_rune != null and hovered_rune.get_parent().get_parent().get_parent().get_parent().get_parent().name == "PlayerUITOP":
		if $Runes.get_current_animation() != "rune_use1" and $Runes.get_current_animation() != "rune_use2" and $Runes.get_current_animation() != "rune_use3":
			if spin_button.disabled == false:
				if hovered_rune.get_parent() == $PlayerUITOP/Runes/RunesSlots/RuneSlot1/DummyContainer or hovered_rune.get_parent() == $PlayerUITOP/Runes/RunesSlots/RuneSlot2/DummyContainer or hovered_rune.get_parent() == $PlayerUITOP/Runes/RunesSlots/RuneSlot3/DummyContainer:
					rune_tooltip.visible = false
					hovered_rune.get_parent().remove_child(hovered_rune)
					hovered_rune.queue_free()
					
					
	if event.is_action_pressed("show_debug") and $PlayerUI/Inventory/TempGenerateSymbols.visible == false:
		$PlayerUI/Inventory/TempGenerateSymbols.visible = true
		$PlayerUITOP/Runes/RunesSlots/TempGenerateRunes.visible = true
		$MapScreen.get_node("DEBUGGENERATE").visible = true
	elif event.is_action_pressed("show_debug") and $PlayerUI/Inventory/TempGenerateSymbols.visible == true:
		$PlayerUI/Inventory/TempGenerateSymbols.visible = false
		$PlayerUITOP/Runes/RunesSlots/TempGenerateRunes.visible = false
		$MapScreen.get_node("DEBUGGENERATE").visible = false
func next_stage():	
	stage+= 1
	stage_variant = randi_range(1, 2)
	lock_buttons("unlock")
	# 根据阶段设置背景图片
	if stage == 1 and stage_variant == 1: $BackgroundColor.set_texture(load("res://Misc/AI_Backgrounds/forest.jpeg"))
	if stage == 1 and stage_variant == 2: $BackgroundColor.set_texture(load("res://Misc/AI_Backgrounds/ratfolk.jpeg"))
	if stage == 2: $BackgroundColor.set_texture(load("res://Misc/AI_Backgrounds/shores.jpeg"))
	if stage == 3: $BackgroundColor.set_texture(load("res://Misc/AI_Backgrounds/desert.jpeg"))
	if stage == 4: $BackgroundColor.set_texture(load("res://Misc/AI_Backgrounds/firepits.jpeg"))
	if stage == 5: $BackgroundColor.set_texture(load("res://Misc/AI_Backgrounds/snowy_mountains.jpeg"))
	$PlayerUITOP/StageText.text = tr("STAGE_TEXT")+ " " + str(stage)
	if TranslationServer.get_locale() == "sch" or TranslationServer.get_locale() == "tch": 
		$PlayerUITOP/StageText.text = tr("STAGE_TEXT")+ str(stage) + tr("STAGE_TEXT_SCH")
	if stage_variant == 1:
		$PlayerUITOP/StageText/stagename.label_settings.set_font_color(Globals.stages_colors[stage])
		$PlayerUITOP/StageText/stagename.text = (Globals.stages[stage])
	if stage_variant == 2:
		$PlayerUITOP/StageText/stagename.label_settings.set_font_color(Globals.stages_colors2[stage])
		$PlayerUITOP/StageText/stagename.text = (Globals.stages2[stage])
	
	
	if stage == 1 and stage_variant == 1: $MapScreen.get_node("BackgroundColor").set_texture(load("res://Misc/AI_Backgrounds/forest.jpeg"))
	if stage == 1 and stage_variant == 2: $MapScreen.get_node("BackgroundColor").set_texture(load("res://Misc/AI_Backgrounds/ratfolk.jpeg"))
	if stage == 2: $MapScreen.get_node("BackgroundColor").set_texture(load("res://Misc/AI_Backgrounds/shores.jpeg"))
	if stage == 3: $MapScreen.get_node("BackgroundColor").set_texture(load("res://Misc/AI_Backgrounds/desert.jpeg"))
	if stage == 4: $MapScreen.get_node("BackgroundColor").set_texture(load("res://Misc/AI_Backgrounds/firepits.jpeg"))
	if stage == 5: $MapScreen.get_node("BackgroundColor").set_texture(load("res://Misc/AI_Backgrounds/snowy_mountains.jpeg"))
	$MapScreen.get_node("Stage/StageText").text = tr("STAGE_TEXT")+ " " + str(stage)
	if TranslationServer.get_locale() == "sch" or TranslationServer.get_locale() == "tch": 
		$MapScreen.get_node("Stage/StageText").text = tr("STAGE_TEXT")+ str(stage) + tr("STAGE_TEXT_SCH")
	if stage_variant == 1:
		$MapScreen.get_node("Stage/StageText/stagename").label_settings.set_font_color(Globals.stages_colors[stage])
		$MapScreen.get_node("Stage/StageText/stagename").text = (Globals.stages[stage])
	if stage_variant == 2:
		$MapScreen.get_node("Stage/StageText/stagename").label_settings.set_font_color(Globals.stages_colors2[stage])
		$MapScreen.get_node("Stage/StageText/stagename").text = (Globals.stages2[stage])
		
	
	reroll_count += 3
	symbol_removal_count += stage
	if stage == 1 and stage_variant == 1: 
		$Enemy/platform.texture = load("res://Textures/misc_textures/platformforest.png")
		$Chest/platform.texture = $Enemy/platform.texture
	elif stage == 1 and stage_variant == 2:
		$Enemy/platform.texture = load("res://Textures/misc_textures/platformratfolk.png")
		$Chest/platform.texture = $Enemy/platform.texture
	elif stage == 2: 
		damage_scaling = 1 + damage_scale_speed*15
		health_scaling = 1 + health_scale_speed*15
		$Enemy/platform.texture = load("res://Textures/misc_textures/platformshores.png")
		$Chest/platform.texture = $Enemy/platform.texture
	elif stage == 3: 
		damage_scaling = 1 + damage_scale_speed*24
		health_scaling = 1 + health_scale_speed*24
		$Enemy/platform.texture = load("res://Textures/misc_textures/platformdesert.png")
		$Chest/platform.texture = $Enemy/platform.texture
	elif stage == 4: 
		damage_scaling = 1 + damage_scale_speed*30
		health_scaling = 1 + health_scale_speed*30
		$Enemy/platform.texture = load("res://Textures/misc_textures/platformlava.png")
		$Chest/platform.texture = $Enemy/platform.texture
	elif stage == 5: 
		damage_scaling = 1 + damage_scale_speed*40
		health_scaling = 1 + health_scale_speed*40
		$Enemy/platform.texture = load("res://Textures/misc_textures/platformmountain.png")
		$Chest/platform.texture = $Enemy/platform.texture
	
	if Globals.curse_level < 3:
		current_health = max_health
		current_mana = max_mana
	$MapScreen.clear_map()
	$MapScreen.generate_map()
	if Globals.selected_character == "elaine" and Globals.selected_passive == 1: elaine_discounts = 2
	
	boss_encounter = false
	
	if Globals.selected_character == "elaine" and Globals.selected_passive == 3:
		gold_count += round(gold_count*0.3)
		
	runes_cooldown_stage()

func on_death_trigger():
	for column in columns:
		for child in column.get_children():
			if child.has_method("on_enemy_death"): child.on_enemy_death()
	stat_total_enemies_killed += 1
	if elite_encounter == true: 
		stat_elites_killed += 1
		Globals.unlock_total_elites_slain += 1
		Globals.save()
		
	if stage == 1 and boss_encounter == true:
		Globals.achievement_stage_1 = true
	if stage == 2 and boss_encounter == true:
		Globals.achievement_stage_2 = true
	if stage == 3 and boss_encounter == true:
		Globals.achievement_stage_3 = true
	if stage == 4 and boss_encounter == true:
		Globals.achievement_stage_4 = true
	if stage == 5 and boss_encounter == true:
		Globals.achievement_stage_5 = true
		
	if boss_encounter == true and current_health >= max_health:
		Globals.achievement_flawless = true
	
		
func toggle_particles():
	var bg_particles = get_node("BackgroundColor/Particles").get_children()
	var bg_particles2 = get_node("BackgroundColor/Particles2").get_children()
	
	if stage_variant == 1:	
		for particle in bg_particles2:
				particle.emitting = false
				particle.visible = false
				
		for particle in bg_particles:
			if particle.get_index() == stage -1:
				particle.emitting = true
				particle.visible = true
			if particle.get_index() != stage -1:
				particle.emitting = false
				particle.visible = false
				
	if stage_variant == 2:	
		for particle in bg_particles:
				particle.emitting = false
				particle.visible = false
				
		for particle in bg_particles2:
			if particle.get_index() == stage -1:
				particle.emitting = true
				particle.visible = true
			if particle.get_index() != stage -1:
				particle.emitting = false
				particle.visible = false

func trigger_enemy_statuses():
	var enemy_statuses = get_node("Enemy/StatusEffectsEnemy").get_children()
	for status in enemy_statuses:
		if status.has_method("trigger_effect"):
			status.trigger_effect()
			statusdelay_time.start()
			Globals.camera.shake(0.1, 1.5)
			await statusdelay_time.timeout
	statusdone_time.start()
func trigger_player_statuses():
	var player_statuses = $Icons/StatusEffectsPlayer.get_children()
	for status in player_statuses:
		if status.has_method("trigger_effect"):
			status.trigger_effect()
			statusdelay_time.start()
			Globals.camera.shake(0.1, 1.5)
			await statusdelay_time.timeout
	statusdone_time.start()

func add_status_enemy(status_type, amount):
	var enemystatuses = get_node("Enemy/StatusEffectsEnemy")
		
	if status_type == tr("POISON_NAME"): status_type = preload("res://Status_Effects/Debuffs/poison.tscn").instantiate()
	elif status_type == tr("BURNING_NAME"): status_type = preload("res://Status_Effects/Debuffs/burning.tscn").instantiate()
	elif status_type == tr("RAGE_NAME"): status_type = preload("res://Status_Effects/Buffs/rage.tscn").instantiate()
	elif status_type == tr("FORTIFIED_NAME"): status_type = preload("res://Status_Effects/Buffs/fortified.tscn").instantiate()
	elif status_type == tr("BLEEDING_NAME"): status_type = preload("res://Status_Effects/Debuffs/bleeding.tscn").instantiate()
	elif status_type == tr("WEAKNESS_NAME"): status_type = preload("res://Status_Effects/Debuffs/weakness.tscn").instantiate()
	elif status_type == tr("FRAIL_NAME"): status_type = preload("res://Status_Effects/Debuffs/frail.tscn").instantiate()
	elif status_type == tr("THORNS_NAME"): status_type = preload("res://Status_Effects/Buffs/thorns.tscn").instantiate()
	elif status_type == tr("REGENERATION_NAME"): status_type = preload("res://Status_Effects/Buffs/regeneration.tscn").instantiate()
	elif status_type == tr("VAMPIRISM_NAME"): status_type = preload("res://Status_Effects/Buffs/vampirism.tscn").instantiate()
	
	var found_status = false
	for status in enemystatuses.get_children():
		if status.get("status_name") == status_type.get("status_name"):
			status.set("status_count", status.get("status_count") + amount)
			found_status = true
	if found_status == false:
		status_type.set("status_count", amount)
		enemystatuses.add_child(status_type)
	
func add_status_player(status_type, amount):
	var playerstatuses = $Icons/StatusEffectsPlayer
	
	if status_type == tr("POISON_NAME"): status_type = preload("res://Status_Effects/Debuffs/poison.tscn").instantiate()
	elif status_type == tr("BURNING_NAME"): status_type = preload("res://Status_Effects/Debuffs/burning.tscn").instantiate()
	elif status_type == tr("POWER_NAME"): status_type = preload("res://Status_Effects/Buffs/power.tscn").instantiate()
	elif status_type == tr("FORTIFIED_NAME"): status_type = preload("res://Status_Effects/Buffs/fortified.tscn").instantiate()
	elif status_type == tr("BLEEDING_NAME"): status_type = preload("res://Status_Effects/Debuffs/bleeding.tscn").instantiate()
	elif status_type == tr("WEAKNESS_NAME"): status_type = preload("res://Status_Effects/Debuffs/weakness.tscn").instantiate()
	elif status_type == tr("FRAIL_NAME"): status_type = preload("res://Status_Effects/Debuffs/frail.tscn").instantiate()
	elif status_type == tr("THORNS_NAME"): status_type = preload("res://Status_Effects/Buffs/thorns.tscn").instantiate()
	elif status_type == tr("REGENERATION_NAME"): status_type = preload("res://Status_Effects/Buffs/regeneration.tscn").instantiate()
	elif status_type == tr("SHOCK_NAME"): status_type = preload("res://Status_Effects/Neutral/shock.tscn").instantiate()
	
	var found_status = false
	for status in playerstatuses.get_children():
		if status.get("status_name") == status_type.get("status_name"):
			status.set("status_count", status.get("status_count") + amount)
			found_status = true
	if found_status == false:
		status_type.set("status_count", amount)
		playerstatuses.add_child(status_type)
		
func _on_reroll_button_pressed():
	$Sounds/Effects/button_click.play()
	if reroll_count > 0:
		reroll_count -= 1
		select_symbol()

func sounds_reset_pitch():
	calc_sound.pitch_scale = 1
	$Sounds/Effects/coin_collect.pitch_scale = 0.9

func _on_options_pressed():
	$Sounds/Effects/button_click.play()
	$Options.disabled = true
	if $OptionsMenu.visible == true:
		$OptionsMenu.options_close()
	if $OptionsMenu.visible == false:
		$OptionsMenu.options_open()
	await $OptionsMenu.anim.animation_finished
	$Options.disabled = false
	
func _on_map_button_pressed():
	$Map_button.disabled = true
	if $MapScreen.visible == true:
		$MapScreen.animation.play("map_unpreview")
		map_close_sfx.play()
	if $MapScreen.visible == false:
		$MapScreen.animation.play("map_preview")
		$MapScreen.set("interactable", false)
		map_open_sfx.play()
	await $MapScreen.animation.animation_finished
	$Map_button.disabled = false
func lock_buttons(mode: String):
	if mode == "lock":
		$Map_button.disabled = true
		spin_button.disabled = true
		get_node("Options").disabled = true
		$PlayerUI/Inventory/RemoveSymbolButton.disabled = true
	if mode == "unlock":
		$Map_button.disabled = false
		spin_button.disabled = false
		get_node("Options").disabled = false
		$PlayerUI/Inventory/RemoveSymbolButton.disabled = false

func set_player_character():
	if Globals.selected_character == "alaric":
		set_game_layout()
		max_health = 65
		current_health = max_health
	if Globals.selected_character == "elaine":
		set_game_layout()
		max_health = 55
		current_health = max_health
		gold_multiplier = gold_multiplier*1.5
	if Globals.selected_character == "baldwin":
		set_game_layout()
		max_health = 80
		current_health = max_health
	if Globals.selected_character == "jango":
		set_game_layout()
		max_health = 60
		current_health = max_health
		
	if Globals.curse_level >= 4: gold_multiplier = gold_multiplier*0.7
func set_game_layout():
	if Globals.selected_character == "alaric":
		$PlayerUITOP/CharacterDisplay.texture = load("res://Textures/misc_textures/knight_icon.png")
		$SlotArea.add_theme_stylebox_override("panel",load("res://Misc/knight_slot_skin.tres"))
		$PlayerUI/Inventory.add_theme_stylebox_override("panel",load("res://Misc/alaric_inv.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("normal",load("res://Misc/alaric_normal.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("hover",load("res://Misc/alaric_hover.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("pressed",load("res://Misc/alaric_normal.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("disabled",load("res://Misc/alaric_disabled.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("normal",load("res://Misc/alaric_normal.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("hover",load("res://Misc/alaric_hover.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("pressed",load("res://Misc/alaric_normal.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("disabled",load("res://Misc/alaric_disabled.tres"))
	
	if Globals.selected_character == "elaine":
		$PlayerUITOP/CharacterDisplay.texture = load("res://Textures/misc_textures/gambler_icon.png")
		$SlotArea.add_theme_stylebox_override("panel",load("res://Misc/pickpocketer_slot_skin.tres"))
		$PlayerUI/Inventory.add_theme_stylebox_override("panel",load("res://Misc/elaine_inv.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("normal",load("res://Misc/elaine_normal.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("hover",load("res://Misc/elaine_hover.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("pressed",load("res://Misc/elaine_normal.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("disabled",load("res://Misc/elaine_disabled.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("normal",load("res://Misc/elaine_normal.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("hover",load("res://Misc/elaine_hover.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("pressed",load("res://Misc/elaine_normal.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("disabled",load("res://Misc/elaine_disabled.tres"))
	if Globals.selected_character == "baldwin":
		$PlayerUITOP/CharacterDisplay.texture = load("res://Textures/misc_textures/barb_icon.png")
		$SlotArea.add_theme_stylebox_override("panel",load("res://Misc/barb_slot_skin.tres"))
		$PlayerUI/Inventory.add_theme_stylebox_override("panel",load("res://Misc/baldwin_inv.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("normal",load("res://Misc/baldwin_normal.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("hover",load("res://Misc/baldwin_hover.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("pressed",load("res://Misc/baldwin_normal.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("disabled",load("res://Misc/baldwin_disabled.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("normal",load("res://Misc/baldwin_normal.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("hover",load("res://Misc/baldwin_hover.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("pressed",load("res://Misc/baldwin_normal.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("disabled",load("res://Misc/baldwin_disabled.tres"))
	if Globals.selected_character == "jango":
		$PlayerUITOP/CharacterDisplay.texture = load("res://Textures/misc_textures/bountyhunter_icon.png")
		$SlotArea.add_theme_stylebox_override("panel",load("res://Misc/bounty_hunter_slot_skin.tres"))
		$PlayerUI/Inventory.add_theme_stylebox_override("panel",load("res://Misc/jango_inv.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("normal",load("res://Misc/jango_normal.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("hover",load("res://Misc/jango_hover.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("pressed",load("res://Misc/jango_normal.tres"))
		$PlayerUI/SpinButton.add_theme_stylebox_override("disabled",load("res://Misc/jango_disabled.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("normal",load("res://Misc/jango_normal.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("hover",load("res://Misc/jango_hover.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("pressed",load("res://Misc/jango_normal.tres"))
		$PlayerUI/Inventory/RemoveSymbolButton.add_theme_stylebox_override("disabled",load("res://Misc/jango_disabled.tres"))
		
	if Globals.curse_level == 0: $PlayerUITOP/CharacterDisplay/Curse.visible = false
	if Globals.curse_level == 1: $PlayerUITOP/CharacterDisplay/Curse.texture = load("res://Textures/misc_textures/gamblerscurse1.png")
	if Globals.curse_level == 2: $PlayerUITOP/CharacterDisplay/Curse.texture = load("res://Textures/misc_textures/gamblerscurse2.png")
	if Globals.curse_level == 3: $PlayerUITOP/CharacterDisplay/Curse.texture = load("res://Textures/misc_textures/gamblerscurse3.png")
	if Globals.curse_level == 4: $PlayerUITOP/CharacterDisplay/Curse.texture = load("res://Textures/misc_textures/gamblerscurse4.png")
	if Globals.curse_level >= 5: $PlayerUITOP/CharacterDisplay/Curse.texture = load("res://Textures/misc_textures/gamblerscurse5.png")
func gold_collect():
	$PlayerUITOP/gold_counter/gold_collect_timer.start()
	var coin = coinflying.instantiate()
	enemy.add_child(coin)
	coin.global_position = enemy.global_position - Vector2(randi_range(-30, 70), randi_range(-20, -10))
	
	
	if elite_encounter == false and boss_encounter == false:
		stat_gold_gained_from_normal_fights += 1
	if elite_encounter == true and boss_encounter == false:
		stat_gold_gained_from_elites += 1
	if elite_encounter == false and boss_encounter == true:
		stat_gold_gained_from_bossess += 1
		
func gold_collect_chest():
	$PlayerUITOP/gold_counter/gold_collect_timer.start()
	var coin = coinflying.instantiate()
	$Chest/CoinSpawnpoint.add_child(coin)
	coin.scale = coin.scale*5
	coin.global_position = $Chest/CoinSpawnpoint.global_position - Vector2(randi_range(-50, 50), randi_range(-30, 30))
func gold_collect_sound():
	$Sounds/Effects/coin_collect.play()
	$Sounds/Effects/coin_collect.pitch_scale += 0.01
func show_open_chest():
	$Chest/OpenChestIcon.set_frame(0)
	animation.play("open_chest_show")
	$Chest/OpenButton.text = tr("OPEN_BUTTON")
	$Chest/keymissing.visible = false
	
	var random_gold_amount = randi_range(30+stage*5, 50+stage*5)
	if Globals.selected_character == "elaine": random_gold_amount = round(random_gold_amount*1.5)
	gold_in_chest = random_gold_amount
	$Chest/reward_popup/Panel/gold_reward/goldnumber.text = str(gold_in_chest) + " " + tr("GOLD_AFTER_NUMBER_TEXT")
	
	if stage == 1: loot_rarity_in_chest = randi_range(0,1)
	if stage == 2: loot_rarity_in_chest = 1
	if stage == 3: loot_rarity_in_chest = randi_range(1,2)
	if stage == 4: loot_rarity_in_chest = 2
	if stage == 5: loot_rarity_in_chest = 2
	
func show_closed_chest():
	has_key = false
	$Chest/ClosedChestIcon.set_frame(0)
	animation.play("closed_chest_show")
	key_used = null
	for key in inventory:
		if key.name == "bronzekey" and key_used == null:
			for child in $PlayerUI/Inventory/VScrollBar/InventoryDisplayItems.get_children():
				if child.name == "bronzekey" and child.get("durability") > 0:
					has_key = true
					key_used = key
					$Chest/OpenButton.text = tr("OPEN_BUTTON")
					$Chest/keymissing.visible = false
					
		elif key.name == "goldenkey" and key_used == null:
			for child in $PlayerUI/Inventory/VScrollBar/InventoryDisplayItems.get_children():
				if child.name == "goldenkey":
					has_key = true
					key_used = key
					$Chest/OpenButton.text = tr("OPEN_BUTTON")
					$Chest/keymissing.visible = false
					
	# 检查是否有钥匙来开启宝箱
	if has_key == true:
		# 计算随机金币数量，基础范围90-120，每阶段增加5
		var random_gold_amount = randi_range(90+stage*5, 120+stage*5)
		# 如果选择的是伊莱恩角色，金币数量增加50%
		if Globals.selected_character == "elaine": random_gold_amount = round(random_gold_amount*1.5)
		# 设置宝箱中的金币数量
		gold_in_chest = random_gold_amount
		# 更新金币奖励显示文本
		$Chest/reward_popup/Panel/gold_reward/goldnumber.text = str(gold_in_chest) + " " + tr("GOLD_AFTER_NUMBER_TEXT")
	# 如果选择伊莱恩角色且被动技能为2（可能是特殊技能），即使没有钥匙也能获得金币
	elif Globals.selected_character == "elaine" and Globals.selected_passive == 2:
		# 计算随机金币数量
		var random_gold_amount = randi_range(90+stage*5, 120+stage*5)
		# 伊莱恩角色金币加成（注意：这里代码有bug，应该是 random_gold_amount = round(random_gold_amount*1.5)）
		if Globals.selected_character == "elaine": round(random_gold_amount*1.5)
		# 设置宝箱中的金币数量
		gold_in_chest = random_gold_amount
		# 更新金币奖励显示文本
		$Chest/reward_popup/Panel/gold_reward/goldnumber.text = str(gold_in_chest) + " " + tr("GOLD_AFTER_NUMBER_TEXT")
	# 如果没有钥匙
	elif has_key == false:
		# 将开启按钮文本改为"继续"按钮
		$Chest/OpenButton.text = tr("CONTINUE_BUTTON")
		# 显示钥匙缺失提示
		$Chest/keymissing.visible = true
		
	if stage == 1: loot_rarity_in_chest = 2
	if stage == 2: loot_rarity_in_chest = randi_range(2,3)
	if stage == 3: loot_rarity_in_chest = 3
	if stage == 4: loot_rarity_in_chest = 3
	if stage == 5: loot_rarity_in_chest = randi_range(3,4)
		
func _on_open_button_pressed():
	lock_buttons("lock")
	if $Chest/OpenChestIcon.visible == true:
		Globals.camera.shake(0.2, 2)
		animation.play("on_open_clicked")
		
		stat_wooden_chests_opened += 1
	if $Chest/ClosedChestIcon.visible == true and has_key == true:
		Globals.camera.shake(0.2, 2)
		animation.play("on_open_clicked")
		
		stat_golden_chests_opened += 1
	
		key_used.set("durability", key_used.get("durability") - 1)
		if key_used.get("durability") <= 0:
			inventory[key_used] -= 1
			var inv_sum = 0
			for item in inventory.keys():
				inv_sum += int(inventory[item])
			if inv_sum < 20:
				inventory[empty] += 1
			update_inventory_display()	
			key_used = null
			
	elif $Chest/ClosedChestIcon.visible == true and Globals.selected_character == "elaine" and Globals.selected_passive == 2:
		Globals.camera.shake(0.2, 2)
		animation.play("on_open_clicked")
		
		stat_golden_chests_opened += 1
		
	elif $Chest/ClosedChestIcon.visible == true and has_key == false:
		Globals.camera.shake(0.1, 1)
		$MapScreen.animation.play("map_show")
		
		
	if loot_rarity_in_chest == 0: 
		$Chest/reward_popup/Panel/item_reward.modulate = "ababab"
		$Chest/GPUParticles2D.modulate = "ababab"
		$Chest/GPUParticles2D2.modulate = "ababab"
		$Chest/reward_popup/Panel/item_reward/symbolrarity.text = tr("COMMON_SYMBOL_TEXT")
	if loot_rarity_in_chest == 1: 
		$Chest/reward_popup/Panel/item_reward.modulate = "4c9644"
		$Chest/GPUParticles2D.modulate = "4c9644"
		$Chest/GPUParticles2D2.modulate = "4c9644"
		$Chest/reward_popup/Panel/item_reward/symbolrarity.text = tr("UNCOMMON_SYMBOL_TEXT")
	if loot_rarity_in_chest == 2: 
		$Chest/reward_popup/Panel/item_reward.modulate = "5d8bf7"
		$Chest/GPUParticles2D.modulate = "5d8bf7"
		$Chest/GPUParticles2D2.modulate = "5d8bf7"
		$Chest/reward_popup/Panel/item_reward/symbolrarity.text = tr("RARE_SYMBOL_TEXT")
	if loot_rarity_in_chest == 3: 
		$Chest/reward_popup/Panel/item_reward.modulate = "9050d8"
		$Chest/GPUParticles2D.modulate = "9050d8"
		$Chest/GPUParticles2D2.modulate = "9050d8"
		$Chest/reward_popup/Panel/item_reward/symbolrarity.text = tr("EPIC_SYMBOL_TEXT")
	if loot_rarity_in_chest == 4: 
		$Chest/reward_popup/Panel/item_reward.modulate = "f68f37"
		$Chest/GPUParticles2D.modulate = "f68f37"
		$Chest/GPUParticles2D2.modulate = "f68f37"
		$Chest/reward_popup/Panel/item_reward/symbolrarity.text = tr("LEGENDARY_SYMBOL_TEXT")

func _on_claim_pressed():
	lock_buttons("unlock")
	$Chest/reward_popup.visible = false
	for x in gold_in_chest:
		stat_gold_gained_from_chests += 1
		gold_collect_chest()
	select_symbol()
func clear_statuses_on_player():
	for status in $Icons/StatusEffectsPlayer.get_children():
		$Icons/StatusEffectsPlayer.remove_child(status)
		status.queue_free()
func enemy_block_anim():
	$Sounds/Effects/enemyblock.play()
	var tween = create_tween()
	tween.tween_property(currentenemy, "modulate", Color(0.55,0.7,0.8,1), 0.05)
	tween.tween_property(currentenemy, "scale", Vector2(1.2, 1.2), 0.1)
	tween.chain().tween_property(currentenemy, "modulate", Color(1,1,1,1), 0.15)
	tween.chain().tween_property(currentenemy, "scale", Vector2(1, 1), 0.1)
func alaric_heal():
	if Globals.selected_character == "alaric":
		if current_health == max_health:
			max_health += 3
		if current_health != max_health:
			current_health += round(max_health*0.1)
		
func baldwin_damage_buff(damage_type):
	if Globals.selected_character == "baldwin" and Globals.selected_passive == 3 and current_health <= max_health*0.5:
		if damage_type == "melee":
			animation.play("baldwin_buff_meleedmg")
			meleedamage += round(meleedamage*0.5)
		if damage_type == "ranged":
			animation.play("baldwin_buff_rangeddmg")
			rangeddamage += round(rangeddamage*0.5)
		if damage_type == "magic":
			animation.play("baldwin_buff_magicdmg")
			magicdamage += round(magicdamage*0.5)
			
# 鲍德温的生命偷取技能函数
func baldwin_lifesteal():
	# 检查当前选择的角色是否为鲍德温
	if Globals.selected_character == "baldwin":
		# 计算生命偷取数量：基础10% + 每阶段增加2%的伤害转换
		# 偷取量 = (近战伤害 + 远程伤害 + 魔法伤害) * (0.10 + 0.02 * 当前阶段)
		var lifesteal_amount = round((meleedamage+rangeddamage+magicdamage)*(0.10 + 0.02*stage))
		# 如果鲍德温选择了被动技能1，生命偷取会同时增加护甲
		if Globals.selected_passive == 1:
			armor += lifesteal_amount
		# 恢复当前生命值
		current_health += lifesteal_amount
		
func jango_heal():
	if Globals.selected_character == "jango":
		if current_health != max_health and elite_encounter == true:
			current_health += round(max_health*0.30)

func _on_main_menu_pressed():
	get_tree().change_scene_to_file("res://Misc/main_menu.tscn")
	
func buff_strength():
	var strength_amount = 0
	for status in $Icons/StatusEffectsPlayer.get_children():
		if status.get("status_name") == tr("POWER_NAME"):
			strength_amount = status.get("status_count")
			
	if strength_amount > 0:
		for symbol in get_tree().get_nodes_in_group("melee"):
			if symbol.get_parent() in Globals.game.columns:
				symbol.set("modifier", symbol.get("modifier") + strength_amount)
				var modifiertext = Globals.modifier_text.duplicate()
				var modifier_found = false
				for child in symbol.get_children():
					if child.name =="modifier_text":
						modifier_found = true
						child.text = "+"+str(symbol.get("modifier"))
				if modifier_found == false:
					symbol.add_child(modifiertext)
					modifiertext.global_position = symbol.global_position + Vector2(5,-45)
					modifiertext.text = "+"+str(symbol.get("modifier"))
				
		for symbol in get_tree().get_nodes_in_group("ranged"):
			if symbol.get_parent() in Globals.game.columns:
				symbol.set("modifier", symbol.get("modifier") + strength_amount)
				var modifiertext = Globals.modifier_text.duplicate()
				var modifier_found = false
				for child in symbol.get_children():
					if child.name =="modifier_text":
						modifier_found = true
						child.text = "+"+str(symbol.get("modifier"))
				if modifier_found == false:
					symbol.add_child(modifiertext)
					modifiertext.global_position = symbol.global_position + Vector2(5,-45)
					modifiertext.text = "+"+str(symbol.get("modifier"))
				
		for symbol in get_tree().get_nodes_in_group("magic"):
			if symbol.get_parent() in Globals.game.columns:
				symbol.set("modifier", symbol.get("modifier") + strength_amount)
				var modifiertext = Globals.modifier_text.duplicate()
				var modifier_found = false
				for child in symbol.get_children():
					if child.name =="modifier_text":
						modifier_found = true
						child.text = "+"+str(symbol.get("modifier"))
				if modifier_found == false:
					symbol.add_child(modifiertext)
					modifiertext.global_position = symbol.global_position + Vector2(5,-45)
					modifiertext.text = "+"+str(symbol.get("modifier"))
		
func show_shop():
	heal_bought = 0
	reset_bought = 0
	reroll_bought = 0
	removal_bought = 0
	gold_on_enter_shop = gold_count
	animation.play("shop_show")
	shop_randomize_symbols()
	shop_randomize_runes()
	shop_set_prices()
	
func shop_randomize_symbols():
	var symbol_chances_shop = Globals.symbol_chances_shop
	var temp_common_symbols = common_symbols
	var temp_uncommon_symbols = uncommon_symbols
	var temp_rare_symbols = rare_symbols
	var temp_epic_symbols = epic_symbols
	var temp_legendary_symbols = legendary_symbols
	
	#clear shop
	for symbol in $Shop/Shop_Items/Symbols/GridContainer.get_children():
		$Shop/Shop_Items/Symbols/GridContainer.remove_child(symbol)
		symbol.queue_free()
	
	#generate symbols
	var key = symbol_chances_shop.keys()[stage-1]
	var chances 
	if stage <= 5:
		chances = symbol_chances_shop[key]
	else:
		chances = symbol_chances_shop["stage5"]
		
		
	var randomized_symbols_shop_list = []	
	var has_duplicate = true
	while has_duplicate == true:
		randomized_symbols_shop_list = []
		for x in range(6):
			var rarity_chance = randf_range(0.01, 100.00)
			if rarity_chance <= chances[0]:
				pickrandom = temp_common_symbols.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1]) and rarity_chance > chances[0]:
				pickrandom = temp_uncommon_symbols.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1] + chances[2]) and rarity_chance > (chances[0] + chances[1]):
				pickrandom = temp_rare_symbols.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1] + chances[2] + chances[3]) and rarity_chance > (chances[0] + chances[1] + chances[2]):
				pickrandom = temp_epic_symbols.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1] + chances[2] + chances[3] + chances[4]) and rarity_chance > (chances[0] + chances[1] + chances[2] + chances[3]):
				pickrandom = temp_legendary_symbols.pick_random().duplicate()
			
			randomized_symbols_shop_list.append(pickrandom)
		
		var found_duplicate = false
		for symbol in randomized_symbols_shop_list:
			for checking_symbol in randomized_symbols_shop_list:
				if symbol != checking_symbol and symbol.get("symbol_name") == checking_symbol.get("symbol_name"):
					found_duplicate = true
					break
		if found_duplicate == false:
			has_duplicate = false
		
	#show randomized symbols in shop menu
	randomized_symbols_shop_list.shuffle()
	for symbol in randomized_symbols_shop_list:
		$Shop/Shop_Items/Symbols/GridContainer.add_child(symbol)
		var shadow = rarity_shadow.instantiate()
		symbol.add_child(shadow)
func shop_randomize_runes():
	var rune_chances_shop = Globals.rune_chances_shop
	var temp_rare_runes = Globals.rare_runes
	var temp_epic_runes = Globals.epic_runes
	var temp_legendary_runes = Globals.legendary_runes
	
	#clear gold runes
	for rune in temp_rare_runes:
		if rune.name == "minor_wealth_rune":
			temp_rare_runes.erase(rune)
	for rune in temp_epic_runes:
		if rune.name == "wealth_rune":
			temp_epic_runes.erase(rune)
	for rune in temp_legendary_runes:
		if rune.name == "superior_wealth_rune":
			temp_legendary_runes.erase(rune)
	
	#clear shop
	for rune in $Shop/Shop_Items/Runes/GridContainer.get_children():
		$Shop/Shop_Items/Runes/GridContainer.remove_child(rune)
		rune.queue_free()
	
	#generate symbols
	var key = rune_chances_shop.keys()[stage-1]
	var chances 
	if stage <= 5:
		chances = rune_chances_shop[key]
	else:
		chances = rune_chances_shop["stage5"]
		
		
	var randomized_runes_shop_list = []	
	var has_duplicate = true
	while has_duplicate == true:
		randomized_runes_shop_list = []
		for x in range(3):
			var rarity_chance = randf_range(0.01, 100.00)
			if rarity_chance <= (chances[0] + chances[1] + chances[2]) and rarity_chance > (chances[0] + chances[1]):
				pickrandom = temp_rare_runes.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1] + chances[2] + chances[3]) and rarity_chance > (chances[0] + chances[1] + chances[2]):
				pickrandom = temp_epic_runes.pick_random().duplicate()
			if rarity_chance <= (chances[0] + chances[1] + chances[2] + chances[3] + chances[4]) and rarity_chance > (chances[0] + chances[1] + chances[2] + chances[3]):
				pickrandom = temp_legendary_runes.pick_random().duplicate()
			
			randomized_runes_shop_list.append(pickrandom)
		
		var found_duplicate = false
		for rune in randomized_runes_shop_list:
			for checking_rune in randomized_runes_shop_list:
				if rune != checking_rune and rune.get("rune_name") == checking_rune.get("rune_name"):
					found_duplicate = true
					break
		if found_duplicate == false:
			has_duplicate = false
		
	#show randomized symbols in shop menu
	randomized_runes_shop_list.shuffle()
	for rune in randomized_runes_shop_list:
		$Shop/Shop_Items/Runes/GridContainer.add_child(rune)
		var shadow = rarity_shadow.instantiate()
		rune.add_child(shadow)
func shop_set_prices():
	var prices_list:Array = []
	for symbol in $Shop/Shop_Items/Symbols/GridContainer.get_children():
		var item_price = load("res://Misc/item_price.tscn").instantiate()
		symbol.add_child(item_price)
		item_price.position = Vector2(2,-36)
		prices_list.append(item_price)
		
	for rune in $Shop/Shop_Items/Runes/GridContainer.get_children():
		var item_price = load("res://Misc/item_price.tscn").instantiate()
		rune.add_child(item_price)
		item_price.position = Vector2(0,-30)
		prices_list.append(item_price)
		
	for x in range (2):
		var random_price = prices_list.pick_random()
		random_price.set("discounted", true)
		
	if Globals.selected_character == "elaine" and elaine_discounts > 0 and Globals.selected_passive == 1:
		$Shop/Shop_Items/Services/ResetShop/ResetPrice.set("discounted", true)
	if Globals.selected_character == "elaine" and elaine_discounts <= 0 and Globals.selected_passive == 1:
		$Shop/Shop_Items/Services/ResetShop/ResetPrice.set("discounted", false)
		
func shop_scale_on_hover():
	for symbol in $Shop/Shop_Items/Symbols/GridContainer.get_children():
		if get_global_mouse_position().distance_to(symbol.global_position) < 30:
			if symbol.scale <= Vector2(1.15, 1.15):
				var tween = create_tween()
				tween.tween_property(symbol, "scale", symbol.scale*1.15, 0.15)
				hovered_shop_item = symbol
		elif get_global_mouse_position().distance_to(symbol.global_position) > 30:
			var tween = create_tween()
			tween.tween_property(symbol, "scale", Vector2(1,1), 0.1)
			
	for rune in $Shop/Shop_Items/Runes/GridContainer.get_children():
		if get_global_mouse_position().distance_to(rune.global_position) < 30:
			if rune.scale <= Vector2(1.15, 1.15):
				var tween = create_tween()
				tween.tween_property(rune, "scale", rune.scale*1.15, 0.15)
				hovered_shop_item = rune
		elif get_global_mouse_position().distance_to(rune.global_position) > 30:
			var tween = create_tween()
			tween.tween_property(rune, "scale", Vector2(1,1), 0.1)
			
	for service in get_tree().get_nodes_in_group("service"):
		if service.is_hovered():
			if service.scale <= Vector2(1.65, 1.65):
				var tween = create_tween()
				tween.tween_property(service, "scale", service.scale*1.15, 0.15)
		elif not service.is_hovered():
			var tween = create_tween()
			tween.tween_property(service, "scale", Vector2(1.5,1.5), 0.1)
func shop_show_service_tooltip():
	var hovered_service
	var position_once:bool
	for status_type in get_tree().get_nodes_in_group("service"):
		if status_type.is_hovered():
			hovered_service = status_type
			
	if hovered_service and hovered_service.is_hovered:
		service_tooltip.visible = true
		if position_once != true:
			service_tooltip.global_position = $Shop/Shop_Items/Services.global_position + Vector2(-35, -134)
			position_once = true
		if hovered_service.name == "Heal":
			service_tooltip.get_node("Name").text = tr("HEAL_SERVICE_TEXT")
			service_tooltip.get_node("Desc").text = tr("HEAL_SERVICE_DESC")
			service_tooltip.get_node("Sprite2D").texture = load("res://Textures/character_passives/shopheal.png")
		if hovered_service.name == "ResetShop":
			service_tooltip.get_node("Name").text = tr("RESET_SERVICE_TEXT")
			service_tooltip.get_node("Desc").text = tr("RESET_SERVICE_DESC")
			service_tooltip.get_node("Sprite2D").texture = load("res://Textures/character_passives/shoprefresh.png")
		if hovered_service.name == "AddReroll":
			service_tooltip.get_node("Name").text = tr("REROLL_SERVICE_TEXT")
			service_tooltip.get_node("Desc").text = tr("REROLL_SERVICE_DESC")
			service_tooltip.get_node("Sprite2D").texture = load("res://Textures/character_passives/shopreroll.png")
		if hovered_service.name == "AddRemoval":
			service_tooltip.get_node("Name").text = tr("REMOVAL_SERVICE_TEXT")
			service_tooltip.get_node("Desc").text = tr("REMOVAL_SERVICE_DESC")
			service_tooltip.get_node("Sprite2D").texture = load("res://Textures/character_passives/shopremoval.png")
		service_tooltip.get_node("Sprite2D").scale = Vector2(3, 3)
	else:
		hovered_service = null
		service_tooltip.visible = false
func shop_buy():
	if hovered_shop_item != null and get_global_mouse_position().distance_to(hovered_shop_item.global_position) < 30 and $OptionsMenu.visible == false and $MapScreen.visible == false and $PlayerUI/Inventory/BG.visible == false:
		var item_price = hovered_shop_item.get_child(-1).get("price")
		var discounted = hovered_shop_item.get_child(-1).get("discounted")
		var discounted_price = hovered_shop_item.get_child(-1).get("discounted_price")
		if discounted == false and gold_count >= item_price:
			Globals.unlock_total_shop_items_bought += 1
			Globals.save()
			var symbol_index = hovered_shop_item.get_index()
			if hovered_shop_item.get("symbol_name"):
				$Sounds/Effects/shopbuy.play()
				gold_count -= item_price
				hovered_shop_item.remove_child(hovered_shop_item.get_child(-1))
				hovered_shop_item.remove_child(hovered_shop_item.get_child(-1))
				$Shop/Shop_Items/Symbols/GridContainer.add_child(empty.duplicate())
				$Shop/Shop_Items/Symbols/GridContainer.move_child($Shop/Shop_Items/Symbols/GridContainer.get_child(-1),symbol_index)
				add_item(hovered_shop_item.duplicate())
				hovered_shop_item.queue_free()
			if hovered_shop_item.get("rune_name"):
				if $PlayerUITOP/Runes/RunesSlots/RuneSlot1/DummyContainer.get_child_count() == 0 or $PlayerUITOP/Runes/RunesSlots/RuneSlot2/DummyContainer.get_child_count() == 0 or $PlayerUITOP/Runes/RunesSlots/RuneSlot3/DummyContainer.get_child_count() == 0:
					$Sounds/Effects/shopbuy.play()
					gold_count -= item_price
					hovered_shop_item.remove_child(hovered_shop_item.get_child(-1))
					hovered_shop_item.remove_child(hovered_shop_item.get_child(-1))
					rune_tooltip.visible = false
					$Shop/Shop_Items/Runes/GridContainer.add_child(empty.duplicate())
					$Shop/Shop_Items/Runes/GridContainer.move_child($Shop/Shop_Items/Runes/GridContainer.get_child(-1),symbol_index)
					add_rune(hovered_shop_item.duplicate())
					hovered_shop_item.queue_free()
				else:
					var rune_missing_text = preload("res://Misc/runemissing.tscn")
					add_child(rune_missing_text.instantiate())
		if discounted == true and gold_count >= discounted_price:
			Globals.unlock_total_shop_items_bought += 1
			Globals.save()
			var symbol_index = hovered_shop_item.get_index()
			if hovered_shop_item.get("symbol_name"):
				$Sounds/Effects/shopbuy.play()
				gold_count -= discounted_price
				hovered_shop_item.remove_child(hovered_shop_item.get_child(-1))
				hovered_shop_item.remove_child(hovered_shop_item.get_child(-1))
				$Shop/Shop_Items/Symbols/GridContainer.add_child(empty.duplicate())
				$Shop/Shop_Items/Symbols/GridContainer.move_child($Shop/Shop_Items/Symbols/GridContainer.get_child(-1),symbol_index)
				add_item(hovered_shop_item.duplicate())
				hovered_shop_item.queue_free()
			if hovered_shop_item.get("rune_name"):
				if $PlayerUITOP/Runes/RunesSlots/RuneSlot1/DummyContainer.get_child_count() == 0 or $PlayerUITOP/Runes/RunesSlots/RuneSlot2/DummyContainer.get_child_count() == 0 or $PlayerUITOP/Runes/RunesSlots/RuneSlot3/DummyContainer.get_child_count() == 0:
					$Sounds/Effects/shopbuy.play()
					gold_count -= discounted_price
					hovered_shop_item.remove_child(hovered_shop_item.get_child(-1))
					hovered_shop_item.remove_child(hovered_shop_item.get_child(-1))
					rune_tooltip.visible = false
					$Shop/Shop_Items/Runes/GridContainer.add_child(empty.duplicate())
					$Shop/Shop_Items/Runes/GridContainer.move_child($Shop/Shop_Items/Runes/GridContainer.get_child(-1),symbol_index)
					add_rune(hovered_shop_item.duplicate())
					hovered_shop_item.queue_free()
				else:
					var rune_missing_text = preload("res://Misc/runemissing.tscn")
					add_child(rune_missing_text.instantiate())

func _on_generate_shopitems_pressed():
	shop_randomize_symbols()
	shop_set_prices()
	
func _on_leave_shop_pressed():
	$Sounds/Effects/shop_enter.play()
	$MapScreen.animation.play("map_show")
	$Map_button.visible = false
	$AutoSpin.visible = false
	$Gamespeed.visible = false
	$Leave_shop.visible = false
	map_open_sfx.play()
	player_in_shop = false

func _on_heal_pressed():
	if gold_count >= $Shop/Shop_Items/Services/Heal/HealPrice.get("price"):
		$Sounds/Effects/shopbuy.play()
		current_health += int(max_health*0.3)
		current_mana += int(max_mana*0.3)
		gold_count -= $Shop/Shop_Items/Services/Heal/HealPrice.get("price")
		heal_bought += 1
func _on_reset_shop_pressed():
	if Globals.selected_character == "elaine" and elaine_discounts > 0:
		elaine_discounts -= 1
		$Sounds/Effects/shopbuy.play()
		shop_randomize_symbols()
		shop_randomize_runes()
		shop_set_prices()
		
	elif gold_count >= $Shop/Shop_Items/Services/ResetShop/ResetPrice.get("price"):
		$Sounds/Effects/shopbuy.play()
		shop_randomize_symbols()
		shop_randomize_runes()
		shop_set_prices()
		gold_count -= $Shop/Shop_Items/Services/ResetShop/ResetPrice.get("price")
		reset_bought += 1
func _on_add_reroll_pressed():
	if gold_count >= $Shop/Shop_Items/Services/AddReroll/RerollPrice.get("price"):
		$Sounds/Effects/shopbuy.play()
		reroll_count += 1
		gold_count -= $Shop/Shop_Items/Services/AddReroll/RerollPrice.get("price")
		reroll_bought += 1
func _on_add_removal_pressed():
	if gold_count >= $Shop/Shop_Items/Services/AddRemoval/RemovalPrice.get("price"):
		$Sounds/Effects/shopbuy.play()
		symbol_removal_count += 1
		gold_count -= $Shop/Shop_Items/Services/AddRemoval/RemovalPrice.get("price")
		removal_bought += 1
		
func runes_cooldown_combat():
	for rune in get_tree().get_nodes_in_group("rune"):
		if rune.get("cooldown_type") == "combat":
			rune.set("cooldown", rune.get("cooldown") - 1)
func runes_cooldown_stage():
	for rune in get_tree().get_nodes_in_group("rune"):
		if rune.get("cooldown_type") == "stage":
			rune.set("cooldown", rune.get("cooldown") - 1)
func _on_temp_generate_runes_pressed():
	$PlayerUITOP/Runes/RunesSlots/RuneSlot1/DummyContainer.remove_child($PlayerUITOP/Runes/RunesSlots/RuneSlot1/DummyContainer.get_child(0))
	$PlayerUITOP/Runes/RunesSlots/RuneSlot2/DummyContainer.remove_child($PlayerUITOP/Runes/RunesSlots/RuneSlot2/DummyContainer.get_child(0))
	$PlayerUITOP/Runes/RunesSlots/RuneSlot3/DummyContainer.remove_child($PlayerUITOP/Runes/RunesSlots/RuneSlot3/DummyContainer.get_child(0))
	
	$PlayerUITOP/Runes/RunesSlots/RuneSlot1/DummyContainer.add_child(Globals.all_runes.pick_random().duplicate())
	$PlayerUITOP/Runes/RunesSlots/RuneSlot2/DummyContainer.add_child(Globals.all_runes.pick_random().duplicate())
	$PlayerUITOP/Runes/RunesSlots/RuneSlot3/DummyContainer.add_child(Globals.all_runes.pick_random().duplicate())
func add_rune(rune):
	if $PlayerUITOP/Runes/RunesSlots/RuneSlot1/DummyContainer.get_child_count() == 0:
		$PlayerUITOP/Runes/RunesSlots/RuneSlot1/DummyContainer.add_child(rune)
	elif $PlayerUITOP/Runes/RunesSlots/RuneSlot2/DummyContainer.get_child_count() == 0:
		$PlayerUITOP/Runes/RunesSlots/RuneSlot2/DummyContainer.add_child(rune)
	elif $PlayerUITOP/Runes/RunesSlots/RuneSlot3/DummyContainer.get_child_count() == 0:
		$PlayerUITOP/Runes/RunesSlots/RuneSlot3/DummyContainer.add_child(rune)

func trigger_bleed_player():
	for status in $Icons/StatusEffectsPlayer.get_children():
			if status.get("status_name") == tr("BLEEDING_NAME"): status.trigger_bleed()
	
func trigger_bleed_enemy():
	for status in $Enemy/StatusEffectsEnemy.get_children():
			if status.get("status_name") == tr("BLEEDING_NAME"): status.trigger_bleed()
	
func stack_items_in_inventory():
	var stackable_symbols_dict:Dictionary = {}
	var first_item = null
	var second_item = null
	
	#create a dictionary with symbol + stack value
	for column in $SlotGrid.get_children():
		for symbol in column.get_children():
			if symbol.get("stacking") and symbol.get("stacking") == true and symbol.get("stacks") < symbol.get("max_stacks"):
				stackable_symbols_dict[symbol] = symbol.get("stacks")
	
	#order symbols by stacks count, highest at the end
	var temp_ordered_stacks:Array
	temp_ordered_stacks = stackable_symbols_dict.values()
	temp_ordered_stacks.sort()
	#assign variables to items from dict
	if temp_ordered_stacks.size() > 1:
		first_item = stackable_symbols_dict.find_key(temp_ordered_stacks[-1])
		stackable_symbols_dict[first_item] = 0
		second_item = stackable_symbols_dict.find_key(temp_ordered_stacks[0])
		stackable_symbols_dict[second_item] = 0
	if first_item != null and second_item != null:
		if first_item.get("stack_name") == second_item.get("stack_name") and stackable_symbols_dict.size() > 1:
			
			for key in inventory.keys():
				if key.get("symbol_name") == first_item.get("symbol_name"): 
					if inventory[key] > 0: inventory[key] -= 1
					
			var item_found = false
			for klucz in inventory.keys():
				if klucz.get("symbol_name") == first_item.get("next_stack").get("symbol_name"):
					inventory[klucz] += 1
					item_found = true
			if item_found == false:
				inventory[first_item.get("next_stack")] = 1
				
			for child in first_item.get_children(): 
				first_item.remove_child(child)
				child.queue_free()
			
			var index = first_item.get_index()
			var next_stack = first_item.get("next_stack").duplicate()
			first_item.get_parent().add_child(next_stack)
			first_item.get_parent().move_child(next_stack,index)
			next_stack.get_child(0).scale = Vector2(5,5)
			
			first_item.get_parent().remove_child(first_item)
			first_item.queue_free()
			
			for child in second_item.get_children(): 
						second_item.remove_child(child)
						child.queue_free()
			destroy_symbol(second_item)

func debuff_weakness_player(damage_type):
	var weakness_amount = 0
	var reduced_amount
	for status in $Icons/StatusEffectsPlayer.get_children():
		if status.get("status_name") == tr("WEAKNESS_NAME"):
			weakness_amount = status.get("status_count")
			reduced_amount = status.get("reduced_amount")
			
	
	if weakness_amount > 0:
		if damage_type == "melee":
			animation.play("weakness_debuff_melee")
			meleedamage = roundi(meleedamage * (1 - reduced_amount*0.01))
		if damage_type == "ranged":
			animation.play("weakness_debuff_ranged")
			rangeddamage = roundi(rangeddamage * (1 - reduced_amount*0.01))
		if damage_type == "magic":
			animation.play("weakness_debuff_magic")
			magicdamage = roundi(magicdamage * (1 - reduced_amount*0.01))
	
func debuff_weakness_enemy():
	for status in $Enemy/StatusEffectsEnemy.get_children():
		if status.get("status_name") == tr("WEAKNESS_NAME"):
			if enemy and enemy.get("debuff"): 
				status.trigger_weakness()
				for intent in enemy_intents.get_children():
					if intent.get("intent_name") == "attack":
						intent.set("value", enemy.get("damage"))
			
func debuff_frail_player():
	var frail_amount = 0
	var reduced_amount
	for status in $Icons/StatusEffectsPlayer.get_children():
		if status.get("status_name") == tr("FRAIL_NAME"):
			frail_amount = status.get("status_count")
			reduced_amount = status.get("reduced_amount")
			
	if frail_amount > 0:
		animation.play("frail_debuff")
		armor = roundi(armor * (1 - reduced_amount*0.01))
			
func debuff_frail_enemy():
	for status in $Enemy/StatusEffectsEnemy.get_children():
		if status.get("status_name") == tr("FRAIL_NAME"):
			if enemy and enemy.get("debuff"): 
				status.trigger_frail()
				for intent in enemy_intents.get_children():
					if intent.get("intent_name") == "armor":
						intent.set("value", enemy.get("base_armor_gain"))

func take_thorns_dmg_player():
	var thorns_amount = 0
	for status in $Enemy/StatusEffectsEnemy.get_children():
		if status.get("status_name") == tr("THORNS_NAME"):
			thorns_amount = status.get("status_count")
			
	stat_total_damage_taken += thorns_amount
	
	var temp_status_count = thorns_amount
	if thorns_amount > 0:
		if armor > 0: 
				$Sounds/Effects/armorblocksfx.play()
				temp_status_count -= armor
				armor -= thorns_amount
		if temp_status_count > 0:
			current_health -= temp_status_count
			$Sounds/Effects/playertakedamagesfx.play()	
func take_thorns_dmg_enemy():
	var thorns_amount = 0
	for status in $Icons/StatusEffectsPlayer.get_children():
		if status.get("status_name") == tr("THORNS_NAME"):
			thorns_amount = status.get("status_count")
			
	stat_thorns_damage_dealt += thorns_amount
			
	var temp_status_count = thorns_amount
	if enemy.get("armor") > 0: 
		temp_status_count -= enemy.get("armor") 
		enemy.set("armor", enemy.get("armor") - thorns_amount)
	if temp_status_count > 0:
		enemy.set("current_health", enemy.get("current_health") - temp_status_count)
	
func bomb_explode_play():
	$Sounds/Effects/bomb_explode.play()

func set_statistics():
	stat_total_damage_dealt += stat_strength_damage_dealt + stat_agility_damage_dealt + stat_magic_damage_dealt + stat_burning_damage_dealt + stat_poison_damage_dealt + stat_bleeding_damage_dealt + stat_thorns_damage_dealt + stat_explosive_damage_dealt
	$GameOver/PopupPanel/KilledBy.text = tr("KILLED_BY_TEXT") + " " + str(enemy.get("enemy_name"))
	
	$GameOver/Statistics/column1/totalenemieskilled.text = tr("ENEMIES_KILLED_STAT") + " " + str(stat_total_enemies_killed)
	$GameOver/Statistics/column1/totaleliteskilled.text = tr("ELITES_KILLED_STAT") + " " + str(stat_elites_killed)
	$GameOver/Statistics/column1/totaldamagedealt.text = tr("DAMAGE_DEALT_STAT") + " " + str(stat_total_damage_dealt)
	$GameOver/Statistics/column1/highestdamagedealt.text = tr("HIGHEST_DAMAGE_STAT") + " " + str(stat_highest_damage_dealt_in_spin)
	$GameOver/Statistics/column1/strengthdamagedealt.text = tr("STR_DAMAGE_STAT") + " " + str(stat_strength_damage_dealt)
	$GameOver/Statistics/column1/agilitydamagedealt.text = tr("AGILITY_DAMAGE_STAT") + " " + str(stat_agility_damage_dealt)
	$GameOver/Statistics/column1/magicdamagedealt.text = tr("MAGIC_DAMAGE_STAT") + " " + str(stat_magic_damage_dealt)
	$GameOver/Statistics/column1/burningdamagedealt.text = tr("BURNING_DAMAGE_STAT") + " " + str(stat_burning_damage_dealt)
	$GameOver/Statistics/column1/poisondamagedealt.text = tr("POISON_DAMAGE_STAT") + " " + str(stat_poison_damage_dealt)
	$GameOver/Statistics/column1/bleedingdamagedealt.text = tr("BLEEDING_DAMAGE_STAT") + " " + str(stat_bleeding_damage_dealt)
	$GameOver/Statistics/column1/thornsdamagedealt.text = tr("THORNS_DAMAGE_STAT") + " " + str(stat_thorns_damage_dealt)
	$GameOver/Statistics/column1/explosivesdamagedealt.text = tr("EXPLOSIVE_DAMAGE_STAT") + " " + str(stat_explosive_damage_dealt)
	
	$GameOver/Statistics/column2/totaldamagetaken.text = tr("TAKEN_DAMAGE_STAT") + " " + str(stat_total_damage_taken)
	$GameOver/Statistics/column2/totalarmorgained.text = tr("ARMOR_GAIN_STAT") + " " + str(stat_total_armor_gained)
	$GameOver/Statistics/column2/woodenchestsopened.text = tr("WCHESTS_OPENED_STAT") + " " + str(stat_wooden_chests_opened)
	$GameOver/Statistics/column2/goldenchestsopened.text = tr("GCHESTS_OPENED_STAT") + " " + str(stat_golden_chests_opened)
	$GameOver/Statistics/column2/totalgoldgained.text = tr("TOTAL_GOLD_GAINED_STAT") + " " + str(stat_total_gold_gained)
	$GameOver/Statistics/column2/goldgainedfromenemies.text = tr("ENEMY_GOLD_GAINED_STAT") + " " + str(stat_gold_gained_from_normal_fights)
	$GameOver/Statistics/column2/goldgainedfromchests.text = tr("CHEST_GOLD_GAINED_STAT") + " " + str(stat_gold_gained_from_chests)
	$GameOver/Statistics/column2/goldgainedfromelites.text = tr("ELITE_GOLD_GAINED_STAT") + " " + str(stat_gold_gained_from_elites)
	$GameOver/Statistics/column2/goldgainedfrombosses.text = tr("BOSS_GOLD_GAINED_STAT") + " " + str(stat_gold_gained_from_bossess)
	
	$Victory/Statistics/column1/totalenemieskilled.text = tr("ENEMIES_KILLED_STAT") + " " + str(stat_total_enemies_killed)
	$Victory/Statistics/column1/totaleliteskilled.text = tr("ELITES_KILLED_STAT") + " " + str(stat_elites_killed)
	$Victory/Statistics/column1/totaldamagedealt.text = tr("DAMAGE_DEALT_STAT") + " " + str(stat_total_damage_dealt)
	$Victory/Statistics/column1/highestdamagedealt.text = tr("HIGHEST_DAMAGE_STAT") + " " + str(stat_highest_damage_dealt_in_spin)
	$Victory/Statistics/column1/strengthdamagedealt.text = tr("STR_DAMAGE_STAT") + " " + str(stat_strength_damage_dealt)
	$Victory/Statistics/column1/agilitydamagedealt.text = tr("AGILITY_DAMAGE_STAT") + " " + str(stat_agility_damage_dealt)
	$Victory/Statistics/column1/magicdamagedealt.text = tr("MAGIC_DAMAGE_STAT") + " " + str(stat_magic_damage_dealt)
	$Victory/Statistics/column1/burningdamagedealt.text = tr("BURNING_DAMAGE_STAT") + " " + str(stat_burning_damage_dealt)
	$Victory/Statistics/column1/poisondamagedealt.text = tr("POISON_DAMAGE_STAT") + " " + str(stat_poison_damage_dealt)
	$Victory/Statistics/column1/bleedingdamagedealt.text = tr("BLEEDING_DAMAGE_STAT") + " " + str(stat_bleeding_damage_dealt)
	$Victory/Statistics/column1/thornsdamagedealt.text = tr("THORNS_DAMAGE_STAT") + " " + str(stat_thorns_damage_dealt)
	$Victory/Statistics/column1/explosivesdamagedealt.text = tr("EXPLOSIVE_DAMAGE_STAT") + " " + str(stat_explosive_damage_dealt)
	
	$Victory/Statistics/column2/totaldamagetaken.text = tr("TAKEN_DAMAGE_STAT") + " " + str(stat_total_damage_taken)
	$Victory/Statistics/column2/totalarmorgained.text = tr("ARMOR_GAIN_STAT") + " " + str(stat_total_armor_gained)
	$Victory/Statistics/column2/woodenchestsopened.text = tr("WCHESTS_OPENED_STAT") + " " + str(stat_wooden_chests_opened)
	$Victory/Statistics/column2/goldenchestsopened.text = tr("GCHESTS_OPENED_STAT") + " " + str(stat_golden_chests_opened)
	$Victory/Statistics/column2/totalgoldgained.text = tr("TOTAL_GOLD_GAINED_STAT") + " " + str(stat_total_gold_gained)
	$Victory/Statistics/column2/goldgainedfromenemies.text = tr("ENEMY_GOLD_GAINED_STAT") + " " + str(stat_gold_gained_from_normal_fights)
	$Victory/Statistics/column2/goldgainedfromchests.text = tr("CHEST_GOLD_GAINED_STAT") + " " + str(stat_gold_gained_from_chests)
	$Victory/Statistics/column2/goldgainedfromelites.text = tr("ELITE_GOLD_GAINED_STAT") + " " + str(stat_gold_gained_from_elites)
	$Victory/Statistics/column2/goldgainedfrombosses.text = tr("BOSS_GOLD_GAINED_STAT") + " " + str(stat_gold_gained_from_bossess)
func alaric_armor():
	# 检查当前选择的角色是否为阿拉里克且选择了被动技能1
	if Globals.selected_character == "alaric" and Globals.selected_passive == 1:
		# 获取所有标记为"armor"组的符号节点
		var selected_group = get_tree().get_nodes_in_group("armor")
		# 遍历所有护甲符号
		for symbol in selected_group:
			# 检查符号是否在游戏列中（即是否被激活使用）
			if symbol.get_parent() in Globals.game.columns:
				# 为护甲符号的修饰符值增加2点
				symbol.set("modifier", symbol.get("value")*2)
				# 复制修饰符文本模板
				var modifiertext = Globals.modifier_text.duplicate()
				# 标记是否找到现有的修饰符文本
				var modifier_found = false
				# 检查符号是否已有修饰符文本子节点
				for child in symbol.get_children():
					if child.name =="modifier_text":
						modifier_found = true
						# 更新现有修饰符文本显示
						child.text = "+"+str(symbol.get("modifier"))
				# 如果没有找到现有的修饰符文本，则添加新的
				if modifier_found == false:
					symbol.add_child(modifiertext)
					# 设置修饰符文本的位置（符号上方偏移）
					modifiertext.global_position = symbol.global_position + Vector2(5,-45)
					# 设置修饰符文本内容
					modifiertext.text = "+"+str(symbol.get("modifier"))
func alaric_strength():
	if Globals.selected_character == "alaric" and Globals.selected_passive == 2:
		if stage > 1:
			add_status_player(tr("POWER_NAME"), 2*(stage - 1))
func alaric_strength_revive():
	if Globals.selected_character == "alaric" and Globals.selected_passive == 3 and alaric_revive_used == true:
		add_status_player(tr("POWER_NAME"), 5)
func alaric_revive():
	alaric_revive_used = true
	current_health = round(max_health*0.5)
	add_status_player(tr("POWER_NAME"), 5)
	for status in $Icons/StatusEffectsPlayer.get_children():
		if status.get("status_type") and status.get("status_type") == "debuff":
			$Icons/StatusEffectsPlayer.remove_child(status)
			status.queue_free()
func baldwin_strength_for_debuff():
	if Globals.selected_character == "baldwin" and Globals.selected_passive == 2:
		add_status_player(tr("POWER_NAME"), 3)
func jango_ambush(damage_type):
	if Globals.selected_character == "jango" and Globals.selected_passive == 2 and jango_ambush_active == true:
		if damage_type == "melee":
			animation.play("baldwin_buff_meleedmg")
			meleedamage += round(meleedamage*2)
		if damage_type == "ranged":
			animation.play("baldwin_buff_rangeddmg")
			rangeddamage += round(rangeddamage*2)
		if damage_type == "magic":
			animation.play("baldwin_buff_magicdmg")
			magicdamage += round(magicdamage*2)
func jango_traps():
	if Globals.selected_character == "jango" and Globals.selected_passive == 3:
		var debuffs_name_array:Array = []
		for status in Globals.all_debuffs:
			debuffs_name_array.append(status.get("status_name"))
		for x in stage:
			Globals.game.add_status_enemy(str(debuffs_name_array.pick_random()), 15)
func calc_exp():
	var xp_gained = stat_total_enemies_killed * 150 + stat_elites_killed * 50 + stat_wooden_chests_opened * 50 + stat_golden_chests_opened * 75
	if stage > 1: xp_gained += stage * 800
	$GameOver/Exp_gained.text = tr("EXPERIENCE_GAINED_TEXT") + " +" + str(xp_gained)
	$Victory/Exp_gained.text = tr("EXPERIENCE_GAINED_TEXT") + " +" + str(xp_gained)
	
	if Globals.selected_character == "alaric": Globals.alaric_total_xp += xp_gained
	if Globals.selected_character == "elaine": Globals.elaine_total_xp += xp_gained
	if Globals.selected_character == "baldwin": Globals.baldwin_total_xp += xp_gained
	if Globals.selected_character == "jango": Globals.jango_total_xp += xp_gained
	Globals.save()
func _on_auto_spin_toggled(button_pressed):
	$Sounds/Effects/button_click.play()
	if button_pressed == false:
		auto_spin = false
	if button_pressed == true:
		auto_spin = true
func debuff_shock():
	var shock_amount = 0
	for status in $Icons/StatusEffectsPlayer.get_children():
		if status.get("status_name") == tr("SHOCK_NAME"):
			shock_amount = status.get("status_count")
			
	if shock_amount > 0:
		var shock_roll = randi_range(0, 1)
		if shock_roll == 0: shock_roll = -shock_amount
		elif shock_roll == 1: shock_roll = shock_amount
		
		for symbol in get_tree().get_nodes_in_group("melee"):
			if symbol.get_parent() in Globals.game.columns:
				symbol.set("modifier", symbol.get("modifier") + shock_roll)
				var modifiertext = Globals.modifier_text.duplicate()
				var modifier_found = false
				for child in symbol.get_children():
					if child.name =="modifier_text":
						modifier_found = true
						if symbol.get("modifier") > 0: child.text = "+"+str(symbol.get("modifier"))
						if symbol.get("modifier") == 0: child.text = ""
						if symbol.get("modifier") < 0: child.text = str(symbol.get("modifier"))
				if modifier_found == false:
					symbol.add_child(modifiertext)
					modifiertext.global_position = symbol.global_position + Vector2(5,-45)
					if symbol.get("modifier") > 0: modifiertext.text = "+"+str(symbol.get("modifier"))
					if symbol.get("modifier") == 0: modifiertext.text = ""
					if symbol.get("modifier") < 0: modifiertext.text = str(symbol.get("modifier"))
				
				
		for symbol in get_tree().get_nodes_in_group("ranged"):
			if symbol.get_parent() in Globals.game.columns:
				symbol.set("modifier", symbol.get("modifier") + shock_roll)
				var modifiertext = Globals.modifier_text.duplicate()
				var modifier_found = false
				for child in symbol.get_children():
					if child.name =="modifier_text":
						modifier_found = true
						if symbol.get("modifier") > 0: child.text = "+"+str(symbol.get("modifier"))
						if symbol.get("modifier") == 0: child.text = ""
						if symbol.get("modifier") < 0: child.text = str(symbol.get("modifier"))
				if modifier_found == false:
					symbol.add_child(modifiertext)
					modifiertext.global_position = symbol.global_position + Vector2(5,-45)
					if symbol.get("modifier") > 0: modifiertext.text = "+"+str(symbol.get("modifier"))
					if symbol.get("modifier") == 0: modifiertext.text = ""
					if symbol.get("modifier") < 0: modifiertext.text = str(symbol.get("modifier"))
				
		for symbol in get_tree().get_nodes_in_group("magic"):
			if symbol.get_parent() in Globals.game.columns:
				symbol.set("modifier", symbol.get("modifier") + shock_roll)
				var modifiertext = Globals.modifier_text.duplicate()
				var modifier_found = false
				for child in symbol.get_children():
					if child.name =="modifier_text":
						modifier_found = true
						if symbol.get("modifier") > 0: child.text = "+"+str(symbol.get("modifier"))
						if symbol.get("modifier") == 0: child.text = ""
						if symbol.get("modifier") < 0: child.text = str(symbol.get("modifier"))
				if modifier_found == false:
					symbol.add_child(modifiertext)
					modifiertext.global_position = symbol.global_position + Vector2(5,-45)
					if symbol.get("modifier") > 0: modifiertext.text = "+"+str(symbol.get("modifier"))
					if symbol.get("modifier") == 0: modifiertext.text = ""
					if symbol.get("modifier") < 0: modifiertext.text = str(symbol.get("modifier"))
func trigger_vampirism_enemy():
	for status in $Enemy/StatusEffectsEnemy.get_children():
			if status.get("status_name") == tr("VAMPIRISM_NAME"): status.trigger_vampirism()
func check_for_achievements():
	if armor >= 500:
		Globals.achievement_armor = true
	if gold_count >= 3000:
		Globals.achievement_gold = true
	if max_health >= 300:
		Globals.achievement_health = true
	if max_mana >= 500:
		Globals.achievement_mana = true
		
	if gold_on_enter_shop >= gold_count + 1500:
		Globals.achievement_spend_shop = true
	for status in $Enemy/StatusEffectsEnemy.get_children():
			if status.get("status_name") == tr("POISON_NAME") and status.get("status_count") >= 350:
				Globals.achievement_poison = true
				
	for status in $Icons/StatusEffectsPlayer.get_children():
			if status.get("status_name") == tr("POWER_NAME") and status.get("status_count") >= 20:
				Globals.achievement_strength = true
				
	for status in $Icons/StatusEffectsPlayer.get_children():
			if status.get("status_name") == tr("THORNS_NAME") and status.get("status_count") >= 100:
				Globals.achievement_thorns = true
func show_tooltip_curse():
	for curseicon in get_tree().get_nodes_in_group("gamblercurse"):
		if get_global_mouse_position().distance_to(curseicon.global_position) <= 22 and $PlayerUITOP/CharacterDisplay/Curse.visible == true:
				
			if Globals.curse_level == 1:
				$GamblerTooltip1.visible = true
				$GamblerTooltip1.global_position = $PlayerUITOP/CharacterDisplay/Curse.global_position + Vector2(20, 0)
				$GamblerTooltip1.get_node("Name").text = tr("GAMBLER_CURSE_TEXT") + " " + str(Globals.curse_level)
				$GamblerTooltip1.get_node("Desc").text = "- " + tr("GAMBLER_CURSE_AFFIX1")
					
			if Globals.curse_level == 2:
				$GamblerTooltip2.visible = true
				$GamblerTooltip2.global_position = $PlayerUITOP/CharacterDisplay/Curse.global_position + Vector2(20, 0)
				$GamblerTooltip2.get_node("Name").text = tr("GAMBLER_CURSE_TEXT") + " " + str(Globals.curse_level)
				$GamblerTooltip2.get_node("Desc").text = "- " + tr("GAMBLER_CURSE_AFFIX1")+"\n" + "- " + tr("GAMBLER_CURSE_AFFIX2")+"\n"
					
			if Globals.curse_level == 3:
				$GamblerTooltip3.visible = true
				$GamblerTooltip3.global_position = $PlayerUITOP/CharacterDisplay/Curse.global_position + Vector2(20, 0)
				$GamblerTooltip3.get_node("Name").text = tr("GAMBLER_CURSE_TEXT") + " " + str(Globals.curse_level)
				$GamblerTooltip3.get_node("Desc").text = "- " + tr("GAMBLER_CURSE_AFFIX1")+"\n" + "- " + tr("GAMBLER_CURSE_AFFIX2")+"\n" + "- " + tr("GAMBLER_CURSE_AFFIX3")+"\n"
					
			if Globals.curse_level == 4:
				$GamblerTooltip4.visible = true
				$GamblerTooltip4.global_position = $PlayerUITOP/CharacterDisplay/Curse.global_position + Vector2(20, 0)
				$GamblerTooltip4.get_node("Name").text = tr("GAMBLER_CURSE_TEXT") + " " + str(Globals.curse_level)
				$GamblerTooltip4.get_node("Desc").text = "- " + tr("GAMBLER_CURSE_AFFIX1")+"\n" + "- " + tr("GAMBLER_CURSE_AFFIX2")+"\n" + "- " + tr("GAMBLER_CURSE_AFFIX3")+"\n" + "- " + tr("GAMBLER_CURSE_AFFIX4")+"\n"
					
			if Globals.curse_level >= 5:
				$GamblerTooltip5.visible = true
				$GamblerTooltip5.global_position = $PlayerUITOP/CharacterDisplay/Curse.global_position + Vector2(20, 0)
				$GamblerTooltip5.get_node("Name").text = tr("GAMBLER_CURSE_TEXT") + " " + str(Globals.curse_level)
				$GamblerTooltip5.get_node("Desc").text = "- " + tr("GAMBLER_CURSE_AFFIX1")+"\n" + "- " + tr("GAMBLER_CURSE_AFFIX2")+"\n" + "- " + tr("GAMBLER_CURSE_AFFIX3")+"\n" + "- " + tr("GAMBLER_CURSE_AFFIX4")+"\n" + "- " + tr("GAMBLER_CURSE_AFFIX5")+"\n"
		elif get_global_mouse_position().distance_to(curseicon.global_position) > 22:
			$GamblerTooltip1.visible = false
			$GamblerTooltip2.visible = false
			$GamblerTooltip3.visible = false
			$GamblerTooltip4.visible = false
			$GamblerTooltip5.visible = false
func unlock_curse():
	if Globals.demo == false:
		for x in range(20):
			if Globals.curse_level == x-1:
				if Globals.selected_character == "alaric" and Globals.alaric_curse_unlocked < x:
					Globals.alaric_curse_unlocked = x
				if Globals.selected_character == "elaine" and Globals.elaine_curse_unlocked < x:
					Globals.elaine_curse_unlocked = x
				if Globals.selected_character == "baldwin" and Globals.baldwin_curse_unlocked < x:
					Globals.baldwin_curse_unlocked = x
				if Globals.selected_character == "jango" and Globals.jango_curse_unlocked < x:
					Globals.jango_curse_unlocked = x
		Globals.save()


func _on_tooltip_visibility_changed():
	$TooltipAnims.stop()
	$TooltipAnims.play("Symbol_Tooltip_Show")
func _on_status_tooltip_visibility_changed():
	$TooltipAnims.stop()
	$TooltipAnims.play("Status_Tooltip_Show")
func _on_rune_tooltip_visibility_changed():
	$TooltipAnims.stop()
	$TooltipAnims.play("Rune_Tooltip_Show")
func _on_service_tooltip_visibility_changed():
	$TooltipAnims.stop()
	$TooltipAnims.play("Service_Tooltip_Show")
func _on_gambler_tooltip_visibility_changed():
	$TooltipAnims.stop()
	$TooltipAnims.play("Gambler_Tooltip_Show")

func _on_temp_generate_symbols_pressed():
	for symbol in Globals.all_symbols:
		add_item(symbol)
	symbol_removal_count += 200
		


func _on_close_demo_message_pressed():
	$AnimationPlayer.play("Demo_Message_Hide")

func _on_wishlist_button_pressed():
	OS.shell_open("https://store.steampowered.com/app/2917350/Spin_Hero/")

func _on_discord_button_pressed():
	OS.shell_open("https://discord.gg/2nfp3RPwr9")
	
func show_campfire():
	$AnimationPlayer.play("campfire_show")
	await $AnimationPlayer.animation_finished
	campfire_generate_static_bundles()
	campfire_generate_random_bundles()
func campfire_generate_static_bundles():
	$AnimationPlayer.play("campfire_bundles_show")
	var bundle_count = 0
	for bundle_grid in get_tree().get_nodes_in_group("bundle_items"):
		bundle_count += 1
		var random_uncommon_count = randi_range(0, 2)
		#remove all items in grid contrainer node for each bundle
		for symbol in bundle_grid.get_children():
			symbol.get_parent().remove_child(symbol)
			symbol.queue_free()
		#add random items to bundles
		var gold_amount = 350 - (random_uncommon_count*100)
		bundle_grid.get_parent().get_node("goldnumber").text = "+ " + str(gold_amount) + "  " + tr("GOLD_AFTER_NUMBER_TEXT")
		
		if bundle_count == 1:
			for i in (3 - random_uncommon_count): bundle_grid.add_child(Globals.common_melee_symbols.pick_random().duplicate())
			for i in (random_uncommon_count):bundle_grid.add_child(Globals.uncommon_melee_symbols.pick_random().duplicate())
			bundle_grid.add_child(Globals.common_armor_symbols.pick_random().duplicate())
			bundle_grid.add_child(Globals.common_misc_symbols.pick_random().duplicate())
			bundle1_gold = gold_amount
		if bundle_count == 2:
			for i in (3 - random_uncommon_count):bundle_grid.add_child(Globals.common_ranged_symbols.pick_random().duplicate())
			for i in (random_uncommon_count): bundle_grid.add_child(Globals.uncommon_ranged_symbols.pick_random().duplicate())
			bundle_grid.add_child(Globals.common_armor_symbols.pick_random().duplicate())
			bundle_grid.add_child(Globals.common_misc_symbols.pick_random().duplicate())
			bundle2_gold = gold_amount
		if bundle_count == 3:
			for i in (3 - random_uncommon_count):bundle_grid.add_child(Globals.common_magic_symbols.pick_random().duplicate())
			for i in (random_uncommon_count):bundle_grid.add_child(Globals.uncommon_magic_symbols.pick_random().duplicate())
			bundle_grid.add_child(Globals.common_armor_symbols.pick_random().duplicate())
			bundle_grid.add_child(Globals.common_misc_symbols.pick_random().duplicate())
			bundle3_gold = gold_amount
func campfire_generate_random_bundles():
	var selected_variant = 0
	for bundle_grid in get_tree().get_nodes_in_group("bundle_random_items"):
		var gold_amount = "0"
		var variant_randomized = randi_range(1, 5)
		while variant_randomized == selected_variant:
			variant_randomized = randi_range(1, 5)
		if selected_variant == 0: selected_variant = variant_randomized
		#reset colors
		bundle_grid.get_node("random1").get_node("TextureRect").modulate = "ababab"
		bundle_grid.get_node("random2").get_node("TextureRect").modulate = "ababab"
		bundle_grid.get_node("random3").get_node("TextureRect").modulate = "ababab"
		bundle_grid.get_node("random4").get_node("TextureRect").modulate = "ababab"
		bundle_grid.get_node("random5").get_node("TextureRect").modulate = "ababab"
		#add random items to bundles
		if variant_randomized == 1:
			gold_amount = 500
			
		if variant_randomized == 2:
			bundle_grid.get_node("random5").get_node("TextureRect").modulate = "5d8bf7"
			gold_amount = 300
		if variant_randomized == 3:
			bundle_grid.get_node("random5").get_node("TextureRect").modulate = "4c9644"
			bundle_grid.get_node("random4").get_node("TextureRect").modulate = "4c9644"
			gold_amount = 400
		if variant_randomized == 4:
			bundle_grid.get_node("random5").get_node("TextureRect").modulate = "4c9644"
			bundle_grid.get_node("random4").get_node("TextureRect").modulate = "4c9644"
			bundle_grid.get_node("random3").get_node("TextureRect").modulate = "4c9644"
			gold_amount = 200
		if variant_randomized == 5:
			bundle_grid.get_node("random5").get_node("TextureRect").modulate = "5d8bf7"
			bundle_grid.get_node("random4").get_node("TextureRect").modulate = "4c9644"
			bundle_grid.get_node("random3").get_node("TextureRect").modulate = "4c9644"
			gold_amount = 100
		
		if bundle4_gold == 0:
			bundle4_gold = gold_amount
		elif bundle4_gold != 0: 
			bundle5_gold = gold_amount
		bundle_grid.get_parent().get_node("goldnumber").text = "+ " + str(gold_amount) + "  " + tr("GOLD_AFTER_NUMBER_TEXT")
func _on_genrate_pressed():
	campfire_generate_static_bundles()
	campfire_generate_random_bundles()
func play_small_crackle():
	$Campfire/sounds/small_crackle.pitch_scale = randf_range(0.45, 0.6)
	$Campfire/sounds/small_crackle.play()

func _on_bundle_1_pressed():
	$Campfire/Bundle1.disabled = true
	$Campfire/pickbundle.visible = false
	$Sounds/Effects/button_click.play()
	gold_count += bundle1_gold
	for symbol in $Campfire/Bundle1/Symbols/GridContainer.get_children():
		add_item(symbol)
	for bundle in get_tree().get_nodes_in_group("bundle_items"):
		play_small_crackle()
		bundle.get_parent().get_parent().disabled = true
		var tween = create_tween()
		tween.tween_property(bundle.get_parent().get_parent(), "scale", bundle.scale*0, 0.2)
		await tween.finished
	for bundle in get_tree().get_nodes_in_group("bundle_random_items"):
		play_small_crackle()
		bundle.get_parent().get_parent().disabled = true
		var tween = create_tween()
		tween.tween_property(bundle.get_parent().get_parent(), "scale", bundle.scale*0, 0.2)
		await tween.finished
		
	$MapScreen.animation.play("map_show")
	$Map_button.visible = false
	$AutoSpin.visible = false
	$Gamespeed.visible = false
	$Leave_shop.visible = false
	map_open_sfx.play()
	await $MapScreen.animation.animation_finished
	$Campfire/sounds/fire_noises.stop()
	for bundle in get_tree().get_nodes_in_group("bundle_items"):
		for item in bundle.get_children():
			item.get_parent().remove_child(item)
func _on_bundle_2_pressed():
	$Campfire/Bundle2.disabled = true
	$Campfire/pickbundle.visible = false
	$Sounds/Effects/button_click.play()
	gold_count += bundle2_gold
	for symbol in $Campfire/Bundle2/Symbols/GridContainer.get_children():
		add_item(symbol)
	
	for bundle in get_tree().get_nodes_in_group("bundle_items"):
		play_small_crackle()
		bundle.get_parent().get_parent().disabled = true
		var tween = create_tween()
		tween.tween_property(bundle.get_parent().get_parent(), "scale", bundle.scale*0, 0.2)
		await tween.finished
	for bundle in get_tree().get_nodes_in_group("bundle_random_items"):
		play_small_crackle()
		bundle.get_parent().get_parent().disabled = true
		var tween = create_tween()
		tween.tween_property(bundle.get_parent().get_parent(), "scale", bundle.scale*0, 0.2)
		await tween.finished
		
	$MapScreen.animation.play("map_show")
	$Map_button.visible = false
	$AutoSpin.visible = false
	$Gamespeed.visible = false
	$Leave_shop.visible = false
	map_open_sfx.play()
	await $MapScreen.animation.animation_finished
	$Campfire/sounds/fire_noises.stop()
	for bundle in get_tree().get_nodes_in_group("bundle_items"):
		for item in bundle.get_children():
			item.get_parent().remove_child(item)
			
func _on_bundle_3_pressed():
	$Campfire/Bundle3.disabled = true
	$Campfire/pickbundle.visible = false
	$Sounds/Effects/button_click.play()
	gold_count += bundle3_gold
	for symbol in $Campfire/Bundle3/Symbols/GridContainer.get_children():
		add_item(symbol)
	
	for bundle in get_tree().get_nodes_in_group("bundle_items"):
		play_small_crackle()
		bundle.get_parent().get_parent().disabled = true
		var tween = create_tween()
		tween.tween_property(bundle.get_parent().get_parent(), "scale", bundle.scale*0, 0.2)
		await tween.finished
	for bundle in get_tree().get_nodes_in_group("bundle_random_items"):
		play_small_crackle()
		bundle.get_parent().get_parent().disabled = true
		var tween = create_tween()
		tween.tween_property(bundle.get_parent().get_parent(), "scale", bundle.scale*0, 0.2)
		await tween.finished

	$MapScreen.animation.play("map_show")
	$Map_button.visible = false
	$AutoSpin.visible = false
	$Gamespeed.visible = false
	$Leave_shop.visible = false
	map_open_sfx.play()
	await $MapScreen.animation.animation_finished
	$Campfire/sounds/fire_noises.stop()
	for bundle in get_tree().get_nodes_in_group("bundle_items"):
		for item in bundle.get_children():
			item.get_parent().remove_child(item)
	
func _on_bundle_4_pressed():
	$Campfire/Bundle4.disabled = true
	$Campfire/pickbundle.visible = false
	$Sounds/Effects/button_click.play()
	gold_count += bundle4_gold
	$Campfire/random_reward_popup/Panel/goldnumber.text = "+ " + str(bundle4_gold) + tr("GOLD_AFTER_NUMBER_TEXT")
	for symbol in $Campfire/random_reward_popup/Panel/GridContainer.get_children():
		symbol.get_parent().remove_child(symbol)
		symbol.queue_free()
	
	for question_mark in $Campfire/Bundle4/Symbols/GridContainer.get_children():
		var question_mark_color = question_mark.get_child(0).modulate.to_html(false)
		if question_mark_color == "ababab":
			var random_item = Globals.common_symbols.pick_random()
			add_item(random_item.duplicate())
			$Campfire/random_reward_popup/Panel/GridContainer.add_child(random_item.duplicate())
		if question_mark_color == "4c9644":
			var random_item = Globals.uncommon_symbols.pick_random()
			add_item(random_item.duplicate())
			$Campfire/random_reward_popup/Panel/GridContainer.add_child(random_item.duplicate())
		if question_mark_color == "5d8bf7":
			var random_item = Globals.rare_symbols.pick_random()
			add_item(random_item.duplicate())
			$Campfire/random_reward_popup/Panel/GridContainer.add_child(random_item.duplicate())
			
	$AnimationPlayer.play("campfire_random_reward_show")
	
	for bundle in get_tree().get_nodes_in_group("bundle_items"):
		play_small_crackle()
		bundle.get_parent().get_parent().disabled = true
		var tween = create_tween()
		tween.tween_property(bundle.get_parent().get_parent(), "scale", bundle.scale*0, 0.2)
		await tween.finished
		for item in bundle.get_children():
			item.queue_free()
	for bundle in get_tree().get_nodes_in_group("bundle_random_items"):
		play_small_crackle()
		bundle.get_parent().get_parent().disabled = true
		var tween = create_tween()
		tween.tween_property(bundle.get_parent().get_parent(), "scale", bundle.scale*0, 0.2)
		await tween.finished
		for item in bundle.get_children():
			item.queue_free()
func _on_bundle_5_pressed():
	$Campfire/Bundle5.disabled = true
	$Campfire/pickbundle.visible = false
	$Sounds/Effects/button_click.play()
	gold_count += bundle5_gold
	$Campfire/random_reward_popup/Panel/goldnumber.text = "+ " + str(bundle5_gold) + tr("GOLD_AFTER_NUMBER_TEXT")
	for symbol in $Campfire/random_reward_popup/Panel/GridContainer.get_children():
		symbol.get_parent().remove_child(symbol)
		symbol.queue_free()
	
	for question_mark in $Campfire/Bundle5/Symbols/GridContainer.get_children():
		var question_mark_color = question_mark.get_child(0).modulate.to_html(false)
		if question_mark_color == "ababab":
			var random_item = Globals.common_symbols.pick_random()
			add_item(random_item.duplicate())
			$Campfire/random_reward_popup/Panel/GridContainer.add_child(random_item.duplicate())
		if question_mark_color == "4c9644":
			var random_item = Globals.uncommon_symbols.pick_random()
			add_item(random_item.duplicate())
			$Campfire/random_reward_popup/Panel/GridContainer.add_child(random_item.duplicate())
		if question_mark_color == "5d8bf7":
			var random_item = Globals.rare_symbols.pick_random()
			add_item(random_item.duplicate())
			$Campfire/random_reward_popup/Panel/GridContainer.add_child(random_item.duplicate())
			
	$AnimationPlayer.play("campfire_random_reward_show")
	
	for bundle in get_tree().get_nodes_in_group("bundle_items"):
		play_small_crackle()
		bundle.get_parent().get_parent().disabled = true
		var tween = create_tween()
		tween.tween_property(bundle.get_parent().get_parent(), "scale", bundle.scale*0, 0.2)
		await tween.finished
		for item in bundle.get_children():
			item.queue_free()
	for bundle in get_tree().get_nodes_in_group("bundle_random_items"):
		play_small_crackle()
		bundle.get_parent().get_parent().disabled = true
		var tween = create_tween()
		tween.tween_property(bundle.get_parent().get_parent(), "scale", bundle.scale*0, 0.2)
		await tween.finished
		for item in bundle.get_children():
			item.queue_free()

func _on_claim_bundle_pressed():
	$AnimationPlayer.play("campfire_random_reward_hide")
	$MapScreen.animation.play("map_show")
	$Map_button.visible = false
	$AutoSpin.visible = false
	$Gamespeed.visible = false
	$Leave_shop.visible = false
	map_open_sfx.play()
	await $MapScreen.animation.animation_finished
	$Campfire/sounds/fire_noises.stop()
	for item in $Campfire/random_reward_popup/Panel/GridContainer.get_children():
			item.queue_free()


func _on_gamespeed_pressed():
	$Sounds/Effects/button_click.play()
	if Engine.time_scale == 1:
		Engine.time_scale = 1.4
	elif Engine.time_scale == 1.4:
		Engine.time_scale = 1.8
	elif Engine.time_scale == 1.8:
		Engine.time_scale = 2.3
	elif Engine.time_scale == 2.3:
		Engine.time_scale = 3
	elif Engine.time_scale == 3:
		Engine.time_scale = 1
	else: Engine.time_scale = 1
	Globals.game_speed = Engine.time_scale
	Globals.save()
func gamespeed_button_icon():
	if Engine.time_scale == 1: $Gamespeed.icon = load("res://Textures/misc_textures/gamespeed1.png")
	if Engine.time_scale == 1.4: $Gamespeed.icon = load("res://Textures/misc_textures/gamespeed2.png")
	if Engine.time_scale == 1.8: $Gamespeed.icon = load("res://Textures/misc_textures/gamespeed3.png")
	if Engine.time_scale == 2.3: $Gamespeed.icon = load("res://Textures/misc_textures/gamespeed4.png")
	if Engine.time_scale == 3: $Gamespeed.icon = load("res://Textures/misc_textures/gamespeed5.png")


func _on_guide_button_pressed():
	$Sounds/Effects/button_click.play()
	$Adventure_Guide.get_node("AnimationPlayer").play("Guide_show")


func _on_backpack_button_pressed():
	$InventoryScene.update_display()
func check_for_top_hat():
	top_hat_found = false
	for symbol in $PlayerUI/Inventory/VScrollBar/InventoryDisplayItems.get_children():
		if symbol.get("symbol_name") == tr("TOP_HAT_NAME"): top_hat_found = true
		
	if top_hat_found == true:
		if Globals.selected_character == "alaric":
			$PlayerUITOP/CharacterDisplay.texture = load("res://Textures/misc_textures/alaric_top_hat.png")
		if Globals.selected_character == "elaine":
			$PlayerUITOP/CharacterDisplay.texture = load("res://Textures/misc_textures/elaine_top_hat.png")
		if Globals.selected_character == "baldwin":
			$PlayerUITOP/CharacterDisplay.texture = load("res://Textures/misc_textures/baldwin_top_hat.png")
		if Globals.selected_character == "jango":
			$PlayerUITOP/CharacterDisplay.texture = load("res://Textures/misc_textures/jango_top_hat.png")
	
	if top_hat_found == false:
		if Globals.selected_character == "alaric":
			$PlayerUITOP/CharacterDisplay.texture = load("res://Textures/misc_textures/knight_icon.png")
		if Globals.selected_character == "elaine":
			$PlayerUITOP/CharacterDisplay.texture = load("res://Textures/misc_textures/gambler_icon.png")
		if Globals.selected_character == "baldwin":
			$PlayerUITOP/CharacterDisplay.texture = load("res://Textures/misc_textures/barb_icon.png")
		if Globals.selected_character == "jango":
			$PlayerUITOP/CharacterDisplay.texture = load("res://Textures/misc_textures/bountyhunter_icon.png")
			
	Globals.top_hat_in_inventory = top_hat_found
