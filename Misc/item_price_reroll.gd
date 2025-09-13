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
		
	if Globals.game.get("gold_count") >= price:
		$Price.add_theme_color_override("font_color", "ffd95c") 
	if Globals.game.get("gold_count") >= discounted_price:
		$DiscountPrice.add_theme_color_override("font_color", "97fd00")
	
	if Globals.game.get("gold_count") < price:
		$Price.add_theme_color_override("font_color", "87948f")
	if Globals.game.get("gold_count") < discounted_price:
		$DiscountPrice.add_theme_color_override("font_color", "87948f") 
		
func _ready():
	var parent_symbol = get_parent()

	if parent_symbol.get("rarity") == "Common":
		price = randi_range(25,35)
		discounted_price = randi_range(10,20)
		
	if parent_symbol.get("rarity") == "Uncommon":
		price = randi_range(50,70)
		discounted_price = randi_range(25,35)
		
	if parent_symbol.get("rarity") == "Rare":
		price = randi_range(100,130)
		discounted_price = randi_range(55,75)
		
		
		
	if parent_symbol.get("rarity") == "Epic":
		price = randi_range(180,230)
		discounted_price = randi_range(100,120)
		
	if parent_symbol.get("rarity") == "Legendary":
		price = randi_range(300,400)
		discounted_price = randi_range(200,240)
		
	if name == "HealPrice":
		price = 50
	if name == "ResetPrice":
		price = 100
	if name == "RerollPrice":
		price = 35
	if name == "RemovalPrice":
		price = 35
		
