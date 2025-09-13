extends Control
var status_name = tr("SHOCK_NAME")
var desc = tr("SHOCK_DESC")
var status_type = "debuff"
var enemy
var player
var status_count = 5
var reduced_amount

func _process(_delta):
	get_node("Counter").text = str(status_count)
	enemy = Globals.game.get("enemy")
	player = Globals.game
	
func enemy_debuff_anim():
	$enemydebuff.play()
	var tween = create_tween()
	tween.tween_property(Globals.game.currentenemy, "modulate", Color(1,1,0.2,1), 0.05)
	tween.tween_property(Globals.game.currentenemy, "scale", Vector2(1.2, 1.2), 0.1)
	tween.chain().tween_property(Globals.game.currentenemy, "modulate", Color(1,1,1,1), 0.15)
	tween.chain().tween_property(Globals.game.currentenemy, "scale", Vector2(1, 1), 0.1)
	
