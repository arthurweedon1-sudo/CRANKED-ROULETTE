extends HSlider

var toggle=0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
var audio_bus_id=AudioServer.get_bus_index("music")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_value_changed(value: float) -> void:
	if value==1.1:
		if toggle==0:
			$"../music warning".visible=true
		toggle=1-toggle
		Player.cranked+=1
	var db=linear_to_db(value)
	AudioServer.set_bus_volume_db(audio_bus_id, db)


func _on_yes_pressed() -> void:
	$"../music warning".visible=false
	AudioServer.set_bus_volume_db(audio_bus_id,20)


func _on_no_pressed() -> void:
	$"../music warning".visible=false
	$".".value=1
