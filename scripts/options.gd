extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"music warning".visible=false
	$"sfx warning".visible=false
	$"master warning".visible=false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void: #exit button
	get_tree().change_scene_to_file("res://scenes/main menu.tscn")


func _on_brightness_value_changed(value: float) -> void:
	if value>1:
		Brightness.environment.adjustment_brightness=20
		Player.cranked+=1
	else:
		Brightness.environment.adjustment_brightness=value*2
	
