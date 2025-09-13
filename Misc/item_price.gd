extends Control
var discounted = false

var price = 0
var discounted_price = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	$Price.text = str(price)
	$DiscountPrice.text = str(discounted_price)
	
	if discounted == false:
		$DiscountPrice.visible = false
		$DiscountCross.visible = false
	if discounted == true:
		$DiscountPrice.visible = true
		$DiscountCross.visible = true
		
	if discounted == false:
		if Globals.game.get("gold_count") < price:
			$Price.add_theme_color_override("font_color", "87948f")
		elif Globals.game.get("gold_count") >= price:
			$Price.add_theme_color_override("font_color", "ffd95c") 
			
	if discounted == true:
		if Globals.game.get("gold_count") < discounted_price:
			$DiscountPrice.add_theme_color_override("font_color", "87948f") 
			$Price.add_theme_color_override("font_color", "87948f")
		if Globals.game.get("gold_count") >= discounted_price:
			$DiscountPrice.add_theme_color_override("font_color", "97fd00")
			$Price.add_theme_color_override("font_color", "ffd95c") 
		
	if name == "HealPrice":
		price = 30 + Globals.game.get("heal_bought") * 30
	if name == "ResetPrice":
		price = 80 + Globals.game.get("reset_bought") * 80
	if name == "RerollPrice":
		price = 30 + Globals.game.get("reroll_bought") * 20
	if name == "RemovalPrice":
		price = 30 + Globals.game.get("removal_bought") * 20
		
func _ready():
	var parent_symbol = get_parent()

	if parent_symbol.get("rarity") == tr("COMMON_TEXT"):
		price = randi_range(40,55)
		discounted_price = randi_range(25,30)
		
	if parent_symbol.get("rarity") == tr("UNCOMMON_TEXT"):
		price = randi_range(80,95)
		discounted_price = randi_range(40,55)
		
	if parent_symbol.get("rarity") == tr("RARE_TEXT"):
		price = randi_range(150,170)
		discounted_price = randi_range(80,95)
		
	if parent_symbol.get("rarity") == tr("EPIC_TEXT"):
		price = randi_range(350,410)
		discounted_price = randi_range(220,235)
		
	if parent_symbol.get("rarity") == tr("LEGENDARY_TEXT"):
		price = randi_range(650,750)
		discounted_price = randi_range(450,480)
		
	if parent_symbol.get("rune_name"):
		price += 70
		discounted_price += 70
