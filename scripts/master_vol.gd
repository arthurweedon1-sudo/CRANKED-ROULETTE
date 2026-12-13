extends HSlider
var audio_bus_id=AudioServer.get_bus_index("Master")
var toggle=0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_master_volume_value_changed(value: float) -> void:
	if value==1.1:
		if toggle==0:
			$"../master warning".visible=true
		toggle=1-toggle
		Player.cranked+=1
	var db=linear_to_db(value)
	AudioServer.set_bus_volume_db(audio_bus_id, db)


func _on_yes_pressed() -> void:
	$"../master warning".visible=false
	AudioServer.set_bus_volume_db(audio_bus_id,20)


func _on_no_pressed() -> void:
	$"../master warning".visible=false
	$".".value=1
