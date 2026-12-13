extends Node2D
var result = 0
var toggle_position=0
var num_bet=0
var colour_bet = 0
var num_of_balls=1
var num_wins=0
var is_green=false
var bet_amt=10
signal type_win(array)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	toggle_position=0
	MusicPlayer.play_track(preload("res://assets/roulette.wav"))
	$wheel.spin_finished.connect(_on_spin_finished)
	$colour_bet.visible=true
	$number_bet.visible=false
	$not_enough.visible=false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$ColorRect/money.text="£"+str(Player.money)


func _on_spin_pressed() -> void:
	if Player.money<(bet_amt*num_of_balls):
		$not_enough.visible=true
		await get_tree().create_timer(6).timeout
		$not_enough.visible=false
	else:
		Player.money-=(bet_amt*num_of_balls)
		$wheel.spin()

func _on_spin_finished(result):
	num_wins=0
	is_green=false
	if toggle_position==1:#number
		for i in range(num_of_balls):
			result=randi_range(0,36)
			if result==num_bet:
				num_wins+=1
			
	else:#colour
		for i in range(num_of_balls):
			result=randi_range(0,36)
			print(result)
			if result==0 and colour_bet==2:
				is_green=true
				num_wins+=1
			elif (result%2==0 and colour_bet==1) or (result%2==1 and colour_bet==0):
				num_wins+=1
	Results.last_spin_details=[bet_amt, toggle_position, num_of_balls, num_wins, is_green]
	get_tree().change_scene_to_file("res://scenes/results.tscn")





func _on_button_toggled(toggled_on: bool) -> void:
	toggle_position=1-toggle_position
	if toggle_position==1:
		$colour_bet.visible=false
		$number_bet.visible=true
	else:
		$colour_bet.visible=true
		$number_bet.visible=false
	


func _on_number_bet_slider_value_changed(value: float) -> void:
	$number_bet/number_bet_slider/Label.text=(str(int(value)))
	num_bet=value
	if value==11:
		Player.cranked+=1
	


func _on_colour_bet_slider_value_changed(value: float) -> void:
	colour_bet=value


func _on_ballslider_value_changed(value: float) -> void:
	num_of_balls=value
	if value==11:
		Player.cranked+=1


func _on_bet_amt_slider_value_changed(value: float) -> void:
	$bet_amt_slider/Label2.text="£"+str(int(value))
	bet_amt=value
	if value==111:
		Player.cranked+=1
