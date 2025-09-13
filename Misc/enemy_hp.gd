extends TextureProgressBar

func _process(_delta):
	var health_number = $healthnumber
	var damage_indicator = $DamageIndicator
	damage_indicator.max_value = max_value
	
	if damage_indicator.value > value and $Timer.time_left == 0:
		$Timer.start()
		await $Timer.timeout
		damage_indicator.value = value
		
	if damage_indicator.value < value:
		damage_indicator.value = value
		
	health_number.text = str(str(value)+"/"+str(max_value))
