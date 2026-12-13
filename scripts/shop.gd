extends Control
var energy_drink_cost=5
var energy_drink_quantity=1
var luck_potion_cost=10
var luck_potion_quantity=1
var money_potion_cost=11
var money_potion_quantity=1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"energy drink info".visible=false
	$"luck potion info2".visible=false
	$"luck potion info3".visible=false
	$not_enough.visible=false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_energy_drink_pressed() -> void:
	$"luck potion info2".visible=false
	$"luck potion info3".visible=false
	$"energy drink info".visible=true
func _on_energy_drink_quantity_value_changed(value: float) -> void:
	energy_drink_cost=5*value
	energy_drink_quantity=value
	$"energy drink info/buy energy drink".text="BUY: £"+str(energy_drink_cost)
	if value==11:
		Player.cranked+=1
func _on_buy_energy_drink_pressed() -> void:
	if Player.money<energy_drink_cost:
		$not_enough.visible=true
		await get_tree().create_timer(6).timeout
		$not_enough.visible=false
	else:
		$"energy drink info".visible=false
		Player.money-=energy_drink_cost
		Player.energy_drinks+=energy_drink_quantity
		


func _on_luck_potion_pressed() -> void:
	$"energy drink info".visible=false
	$"luck potion info3".visible=false
	$"luck potion info2".visible=true
func _on_luck_potion_value_changed(value: float) -> void:
	luck_potion_cost=10*value
	luck_potion_quantity=value
	if value==11:
		Player.cranked+=1
func _on_buy_luck_potion_pressed() -> void:
	if Player.money<luck_potion_cost:
		$not_enough.visible=true
		await get_tree().create_timer(6).timeout
		$not_enough.visible=false
	else:
		$"luck potion info2".visible=false
		Player.money-=luck_potion_cost
		Player.luck_potions+=luck_potion_quantity



func _on_money_potion_pressed() -> void:
	$"energy drink info".visible=false
	$"luck potion info2".visible=false
	$"luck potion info3".visible=true
func _on_moneypotion_quantity_value_changed(value: float) -> void:
	money_potion_cost=10*value
	money_potion_quantity=value
	if value==11:
		Player.cranked+=1
func _on_buy_money_potion_pressed() -> void:
	if Player.money<money_potion_cost:
		$not_enough.visible=true
		await get_tree().create_timer(6).timeout
		$not_enough.visible=false
	else:
		$"luck potion info3".visible=false
		Player.money-=money_potion_cost
		Player.luck_potions+=money_potion_quantity


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/room.tscn")
