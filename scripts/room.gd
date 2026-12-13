extends Node2D
var Can_Interact_table: bool=false
var Can_Interact_shop: bool=false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$table/Label.visible=false
	MusicPlayer.play_track(preload("res://assets/room theme.wav"))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Can_Interact_table and Input.is_action_just_pressed("interact"):
		get_tree().change_scene_to_file("res://scenes/tabletop.tscn")
	elif Can_Interact_shop and Input.is_action_just_pressed("interact"):
		get_tree().change_scene_to_file("res://scenes/shop.tscn")
	$balance/Label.text="£"+str(Player.money)
	$crankometer.frame=Player.cranked



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name==("player"):
		Can_Interact_table=true
		$table/Label.visible=true


func _on_interact_areas_body_exited(body: Node2D) -> void:
	if body.name==("player"):
		Can_Interact_table=false
		$table/Label.visible=false


func _on_interact_area_shop_body_entered(body: Node2D) -> void:
	if body.name==("player"):
		Can_Interact_shop=true
		$shop/Label.visible=true

func _on_interact_area_shop_body_exited(body: Node2D) -> void:
	if body.name==("player"):
		Can_Interact_shop=false
		$shop/Label.visible=false
