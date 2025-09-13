extends Panel

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if get_parent().get_parent().get("rarity") == tr("COMMON_TEXT"):
		add_theme_stylebox_override("panel",load("res://Misc/shadow_common.tres"))
	if get_parent().get_parent().get("rarity") == tr("UNCOMMON_TEXT"):
		add_theme_stylebox_override("panel",load("res://Misc/shadow_uncommon.tres"))
	if get_parent().get_parent().get("rarity") == tr("RARE_TEXT"):
		add_theme_stylebox_override("panel",load("res://Misc/shadow_rare.tres"))
	if get_parent().get_parent().get("rarity") == tr("EPIC_TEXT"):
		add_theme_stylebox_override("panel",load("res://Misc/shadow_epic.tres"))
	if get_parent().get_parent().get("rarity") == tr("LEGENDARY_TEXT"):
		add_theme_stylebox_override("panel",load("res://Misc/shadow_legendary.tres"))
	
