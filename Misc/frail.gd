extends Control
var status_name = tr("FRAIL_NAME")
var desc = tr("FRAIL_DESC")
var status_type = "debuff"
var enemy
var player
var status_count = 0
var reduced_amount

func _process(_delta):
	get_node("Counter").text = str(status_count)
	enemy = Globals.game.get("enemy")
	player = Globals.game
	reduced_amount = 2*status_count
	if reduced_amount > 60: reduced_amount = 60
	desc = tr("FRAIL_DESC") +"\n" + tr("FRAIL_REDUCED")+ " " +str(reduced_amount)+"%"
	
func trigger_frail():
	if get_parent().name == "StatusEffectsEnemy" and enemy != null:
		if status_count <= 0:
			get_parent().remove_child(self)
			queue_free()
			
		if status_count > 0 and enemy.get("base_armor_gain"):
			enemy.set("base_armor_gain", roundi(Globals.game.dummy_base_armor_gain * (1 - reduced_amount*0.01)))
	
func enemy_debuff_anim():
	$enemydebuff.play()
	var tween = create_tween()
	tween.tween_property(Globals.game.currentenemy, "modulate", Color(0.3,0.3,0.3,1), 0.05)
	tween.tween_property(Globals.game.currentenemy, "scale", Vector2(1.2, 1.2), 0.1)
	tween.chain().tween_property(Globals.game.currentenemy, "modulate", Color(1,1,1,1), 0.15)
	tween.chain().tween_property(Globals.game.currentenemy, "scale", Vector2(1, 1), 0.1)
	
