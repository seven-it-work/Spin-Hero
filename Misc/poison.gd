extends Control
var status_name = tr("POISON_NAME")
var desc = tr("POISON_DESC")
var status_type = "debuff"
var enemy
var player
var status_count = 0.0

func _process(_delta):
	get_node("Counter").text = str(status_count)
	enemy = Globals.game.get("enemy")
	player = Globals.game
	
func trigger_effect():
	if get_parent() and get_parent().name == "StatusEffectsEnemy":
		enemy.set("current_health", enemy.get("current_health") - status_count)
		trigger_anim()
		Globals.game.animation.play("enemy_hurt")
		status_count -= 1
		
		Globals.game.set("stat_poison_damage_dealt", Globals.game.get("stat_poison_damage_dealt") + status_count)
		
		if status_count <= 0:
			get_parent().remove_child(self)
			queue_free()
	if get_parent() and get_parent().name == "StatusEffectsPlayer":
		player.set("current_health", player.get("current_health") - status_count)
		trigger_anim()
		
		Globals.game.set("stat_total_damage_taken", Globals.game.get("stat_total_damage_taken") + status_count)
		
		status_count -= 1
		if status_count <= 0:
			get_parent().remove_child(self)
			queue_free()

func trigger_anim():
	var tween = create_tween()
	$poisonSFX.play()
	tween.tween_property(self, "scale", scale*1.4, 0.1)
	tween.chain().tween_property(self, "scale", Vector2(1, 1), 0.2)
	
func enemy_debuff_anim():
	$enemydebuff.play()
	var tween = create_tween()
	tween.tween_property(Globals.game.currentenemy, "modulate", Color(1,0.5,0,1), 0.05)
	tween.tween_property(Globals.game.currentenemy, "scale", Vector2(1.2, 1.2), 0.1)
	tween.chain().tween_property(Globals.game.currentenemy, "modulate", Color(1,1,1,1), 0.15)
	tween.chain().tween_property(Globals.game.currentenemy, "scale", Vector2(1, 1), 0.1)
	
