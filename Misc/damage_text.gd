extends Label
@onready var particle = preload("res://Misc/damage_add_particle.tscn")
@onready var timer = get_node("Timer")
@onready var meleesum = get_tree().get_first_node_in_group("meleesum")
@onready var rangedsum = get_tree().get_first_node_in_group("rangedsum")
@onready var magicsum = get_tree().get_first_node_in_group("magicsum")
@onready var armorsum = get_tree().get_first_node_in_group("armorsum")
@onready var game = get_tree().get_first_node_in_group("game")
func _ready():
	var type = get_parent().weapon_type
	var randint = randf_range(0.3,0.4)
	if type == "Melee":
		add_theme_color_override("font_color", "ff6e4a")
		await timer.timeout
		var tweenmove = create_tween()
		tweenmove.tween_property(self, "global_position", meleesum.global_position, randint).set_trans(Tween.TRANS_SINE)
		await tweenmove.finished
		meleesum.add_child(particle.instantiate())
		game.meleedamage += int(self.text)
	if type == "Ranged":
		add_theme_color_override("font_color", "6ab675")
		await timer.timeout
		var tweenmove = create_tween()
		tweenmove.tween_property(self, "global_position", rangedsum.global_position, randint).set_trans(Tween.TRANS_SINE)
		await tweenmove.finished
		rangedsum.add_child(particle.instantiate())
		game.rangeddamage += int(self.text)
	if type == "Magic":
		add_theme_color_override("font_color", "48aedd")
		await timer.timeout
		var tweenmove = create_tween()
		tweenmove.tween_property(self, "global_position", magicsum.global_position, randint).set_trans(Tween.TRANS_SINE)
		await tweenmove.finished
		magicsum.add_child(particle.instantiate())
		game.magicdamage += int(self.text)
	if type == "Armor":
		Globals.game.set("armor_pre_calc", Globals.game.get("armor_pre_calc") + int(text)) 
		add_theme_color_override("font_color", "b8d5f7")
		await timer.timeout
		var tweenmove = create_tween()
		tweenmove.tween_property(self, "global_position", armorsum.global_position, randint).set_trans(Tween.TRANS_SINE)
		await tweenmove.finished
		armorsum.add_child(particle.instantiate())
		game.armor += int(self.text)
	queue_free()
	
