extends Node2D
class_name Results
static var last_spin_details= []
var bet_amt
var toggle_position #1=num 0=col
var num_of_balls
var num_wins
var is_green
var win_amt

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(last_spin_details)
	if last_spin_details.is_empty():
		return
	_on_type_win(last_spin_details)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _on_type_win(array):
	#[bet_amt, toggle_position, num_of_balls, num_wins, is_green]
	win_amt=0
	bet_amt=array[0]
	toggle_position=array[1]
	num_of_balls=array[2]
	num_wins=array[3]
	is_green=array[4]
	if is_green:
		win_amt=num_wins*50*bet_amt
	elif toggle_position==0:
		win_amt=num_wins*2*bet_amt
	else:
		win_amt=num_wins*40*bet_amt
	$amt_bet_lbl.text= "Amount bet: "+str(bet_amt)
	$amt_won_lbl.text= "Amount won: "+str(win_amt)
	Player.money+=win_amt


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/tabletop.tscn")
