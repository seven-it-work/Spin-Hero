extends Control
var status_name = tr("BURNING_NAME")
var desc = tr("BURNING_DESC")
var status_type = "debuff"
var enemy
var player
var status_count = 0.0

func _process(_delta):
	get_node("Counter").text = str(status_count)
	enemy = Globals.game.get("enemy")
	player = Globals.game
	
func trigger_effect():
	if get_parent().name == "StatusEffectsEnemy":
		var temp_status_count = status_count
		if enemy.get("armor") > 0: 
			temp_status_count -= enemy.get("armor") 
			enemy.set("armor", enemy.get("armor") - status_count)
		if temp_status_count > 0:
			enemy.set("current_health", enemy.get("current_health") - temp_status_count)
		trigger_anim()
		Globals.game.animation.play("enemy_hurt")
		status_count = round(status_count*0.66)
		
		Globals.game.set("stat_burning_damage_dealt", Globals.game.get("stat_burning_damage_dealt") + status_count)
		
		if status_count <= 0:
			get_parent().remove_child(self)
			queue_free()
			
	if get_parent().name == "StatusEffectsPlayer":
		var temp_status_count = status_count
		if player.get("armor") > 0: 
			temp_status_count -= player.get("armor") 
			player.set("armor", player.get("armor") - status_count)
		if temp_status_count > 0:
			player.set("current_health", player.get("current_health") - temp_status_count)
		trigger_anim()
		
		Globals.game.set("stat_total_damage_taken", Globals.game.get("stat_total_damage_taken") + status_count)
		
		status_count = round(status_count*0.66)
		if status_count <= 0:
			get_parent().remove_child(self)
			queue_free()

func trigger_anim():
	var tween = create_tween()
	$burningSFX.play()
	tween.tween_property(self, "scale", scale*1.4, 0.1)
	tween.chain().tween_property(self, "scale", Vector2(1, 1), 0.2)
	
func enemy_debuff_anim():
	$enemydebuff.play()
	var tween = create_tween()
	tween.tween_property(Globals.game.currentenemy, "modulate", Color(1,0.5,0,1), 0.05)
	tween.tween_property(Globals.game.currentenemy, "scale", Vector2(1.2, 1.2), 0.1)
	tween.chain().tween_property(Globals.game.currentenemy, "modulate", Color(1,1,1,1), 0.15)
	tween.chain().tween_property(Globals.game.currentenemy, "scale", Vector2(1, 1), 0.1)
	
