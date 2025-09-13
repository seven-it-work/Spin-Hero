extends Control
@onready var game = Globals.game
@onready var animation = $AnimationPlayer
var layouts: Array
var selected_layout
var clicked_point
var interactable = true

func _ready():
	layouts = Globals.get("map_layouts")
	$AnimationPlayer.stop()
	$AnimationPlayer.play("stage_highlight")
	await $AnimationPlayer.animation_finished
	
	
func clear_map():
	for layout in get_tree().get_nodes_in_group("map_layout"):
		for point in get_tree().get_nodes_in_group("map_point"):
			point.queue_free()
			
		layout.get_parent().remove_child(layout)
		layout.queue_free()
func generate_map():
		var chest_counter = randi_range(3,3)
		if Globals.selected_character == "elaine" and Globals.selected_passive == 2:
			chest_counter += 1
		var elite_counter = randi_range(4, 5)
		if Globals.selected_character == "jango":
			elite_counter += 2
		var corrupted_elite_counter = randi_range(0, 1)
		
		selected_layout = layouts.pick_random().instantiate()
		$MapLayout.add_child(selected_layout)
		
		#set first points active
		for point in get_tree().get_nodes_in_group("map_point"):
			if point.position.x == 128:
				if get_parent().stage == 1:
					point.set("point_type", "campfire")
				point.animation.play("active")
			if point.position.x == 896:
				point.set("point_type", "boss")
		
		var shop_close_found = false
		for point in get_tree().get_nodes_in_group("map_point"):
			if point.position.x == 832:
				shop_close_found = true
				point.set("point_type", "shop")
		for point in get_tree().get_nodes_in_group("map_point"):
			if shop_close_found == false and point.position == Vector2(768,280):
				point.set("point_type", "shop")
				
				
		while elite_counter > 0:
			var random_point = get_tree().get_nodes_in_group("map_point").pick_random()
			if random_point.get("point_type") == "battle" and random_point.position.x > 195:
				random_point.set("point_type", "elite")
				elite_counter -= 1
				
		while corrupted_elite_counter > 0:
			var random_point = get_tree().get_nodes_in_group("map_point").pick_random()
			if random_point.get("point_type") == "battle" and random_point.position.x > 195:
				random_point.set("point_type", "corrupted_elite")
				corrupted_elite_counter -= 1
				
		while chest_counter > 0:
			var random_point = get_tree().get_nodes_in_group("map_point").pick_random()
			if random_point.get("point_type") == "battle" and random_point.position.x > 195:
				var random_variant = randi_range(1,3)
				if random_variant <= 2:
					random_point.set("point_type", "open_chest")
				if random_variant > 2:
					random_point.set("point_type", "closed_chest")
					
				if chest_counter == 2: random_point.set("point_type", "open_chest")
				if chest_counter == 1: random_point.set("point_type", "closed_chest")
				chest_counter -= 1
				
				
		#create new lines
		for point in get_tree().get_nodes_in_group("map_point"):
			for close_point in get_tree().get_nodes_in_group("map_point"):
				if point.global_position.x < close_point.global_position.x:
					if point.global_position.distance_to(close_point.global_position) < 150:
						var line = load("res://Misc/Map Gen/line.tscn").instantiate()
						selected_layout.get_child(0).get_child(0).add_child(line)
						line.global_position = point.global_position
						line.set_points([Vector2(0,0), close_point.global_position - point.global_position])
func _input(event):
	if event.is_action_pressed("left_click") and visible == true and interactable == true and $MapLayout.visible == true and Globals.game.get_node("OptionsMenu").visible == false and Globals.game.get_node("InventoryScene").visible == false:
		select_point()
func select_point():
	if clicked_point != null:
		clicked_point.animation.play("RESET")
		clicked_point.animation.play("disabled")
	
	for point in get_tree().get_nodes_in_group("map_point"):
		if point.get("hovered") == true:
			clicked_point = point
			Globals.game.map_select_sfx.play()
			Globals.game.map_close_sfx.play()
			go_to_area()
	for point in get_tree().get_nodes_in_group("map_point"):
		if clicked_point != null and clicked_point.global_position.x >= point.global_position.x:
			if point.animation.get_current_animation() != "inactive" and point.animation.get_current_animation() != "disabled":
				point.animation.play("inactive")
				point.get_node("Corrupted_particle").visible = false
		if clicked_point != null and clicked_point.global_position.x < point.global_position.x:
			if clicked_point.global_position.distance_to(point.global_position) < 150:
				point.animation.play("active")
				
		if clicked_point != null:
			clicked_point.animation.play("selected")
func go_to_area():
	interactable = false
	if clicked_point.get("point_type") == "battle":
		animation.play("map_hide")
		Globals.game.animation.play("show_main_scene_after_chestorshop")
		await Globals.game.animation.animation_finished
		Globals.game.set_new_enemy()
		await animation.animation_finished
	if clicked_point.get("point_type") == "elite":
		animation.play("map_hide")
		Globals.game.animation.play("show_main_scene_after_chestorshop")
		await Globals.game.animation.animation_finished
		Globals.game.set("elite_encounter", true)
		Globals.game.set_new_enemy()
		await animation.animation_finished
	if clicked_point.get("point_type") == "corrupted_elite":
		animation.play("map_hide")
		Globals.game.animation.play("show_main_scene_after_chestorshop")
		await Globals.game.animation.animation_finished
		Globals.game.set("elite_encounter", true)
		Globals.game.set("corrupted_elite_encounter", true)
		Globals.game.set_new_enemy()
		await animation.animation_finished
	if clicked_point.get("point_type") == "boss":
		animation.play("map_hide")
		Globals.game.animation.play("show_main_scene_after_chestorshop")
		await Globals.game.animation.animation_finished
		Globals.game.set("boss_encounter", true)
		if Globals.game.get("stage") == 4 and Globals.demo == true: Globals.game.set("final_boss", true)
		if Globals.game.get("stage") == 5: Globals.game.set("final_boss", true)
		Globals.game.set_boss()
		await animation.animation_finished
	if clicked_point.get("point_type") == "open_chest":
		animation.play("map_hide")
		Globals.game.animation.play("show_main_scene_after_chestorshop")
		await Globals.game.animation.animation_finished
		Globals.game.show_open_chest()
		await animation.animation_finished
	if clicked_point.get("point_type") == "closed_chest":
		animation.play("map_hide")
		Globals.game.animation.play("show_main_scene_after_chestorshop")
		await Globals.game.animation.animation_finished
		Globals.game.show_closed_chest()
		await animation.animation_finished
	if clicked_point.get("point_type") == "shop":
		animation.play("map_hide")
		$shop_enter.play()
		Globals.game.animation.play("show_main_scene_after_chestorshop")
		await Globals.game.animation.animation_finished
		Globals.game.set("player_in_shop", true)
		Globals.game.show_shop()
		await animation.animation_finished
	if clicked_point.get("point_type") == "campfire":
		animation.play("map_hide")
		Globals.game.animation.play("show_main_scene_after_chestorshop")
		await Globals.game.animation.animation_finished
		Globals.game.show_campfire()
		await animation.animation_finished
func map_button_visible():
	Globals.game.get("map_button").visible = true
	Globals.game.get_node("AutoSpin").visible = true
	Globals.game.get_node("Gamespeed").visible = true

func _on_button_pressed():
	clear_map()
	generate_map()
func set_interactable():
	Globals.game.lock_buttons("unlock")
	interactable = true
func next_stage_map():
	if Globals.game.get("boss_encounter") == true:
		Globals.game.next_stage()
		$BackgroundColor/BlackBoxStageHighlight.visible = true
		$BackgroundColor/BlackBoxStageHighlight.modulate = "ffffff"
		$AnimationPlayer.stop()
		visible = true
		modulate = "ffffff"
		$AnimationPlayer.play("stage_highlight")
		interactable = true
func play_particle():
	for point in get_tree().get_nodes_in_group("map_point"):
		if point.get("point_type") == "corrupted_elite": point.get_node("Corrupted_particle").visible = true
		else: point.get_node("Corrupted_particle").visible = false
