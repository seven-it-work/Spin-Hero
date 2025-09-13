extends TextureProgressBar
@onready var health_number = $healthnumber
@onready var damage_indicator = $DamageIndicator
@onready var heal_indicator = $HealIndicator
@onready var heal_timer = $HealTimer
func _process(_delta):
	
	damage_indicator.max_value = max_value
	heal_indicator.max_value = max_value
	if damage_indicator.value > value and $Timer.time_left == 0:
		$Timer.start()
		if $HealTimer.time_left == 0: $AnimationPlayer.play("take_damage")
		await $Timer.timeout
		damage_indicator.value = value
		
	if damage_indicator.value < value:
		damage_indicator.value = value
		
	if value > heal_indicator.value and $HealTimer.time_left == 0:
		$HealTimer.start()
		var temp_heal_indicator = heal_indicator.value
		heal_indicator.value = value
		value = temp_heal_indicator
		$AnimationPlayer.play("heal_up")
		await $HealTimer.timeout
		value = heal_indicator.value
	if value < heal_indicator.value and $HealTimer.time_left == 0:
		heal_indicator.value = value
		
	if $HealTimer.time_left == 0:
		health_number.text = str(str(value)+"/"+str(max_value))
	
