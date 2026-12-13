extends Node2D
@onready var animated_sprite_2d: AnimatedSprite2D = $wheel/AnimatedSprite2D
var result=0
var fps: float=50
var can_spin:bool=true
signal spin_finished(result)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spin():
	if can_spin:
		can_spin=false
		fps=5.0
		result= randi_range(0, 36)
		#accelerate
		for i in range(37):
			$wheel/AnimatedSprite2D.frame=i%37
			$"../AudioStreamPlayer2D".play()
			await get_tree().create_timer(1/fps).timeout
			fps+=100.0/37.0
		#spin 3 full rotations
		for i in range(111):
			$wheel/AnimatedSprite2D.frame=i%37
			$"../AudioStreamPlayer2D".play()
			await get_tree().create_timer(1/fps).timeout
		#decelerate
		for i in range(result+148):
			$wheel/AnimatedSprite2D.frame=i%37
			$"../AudioStreamPlayer2D".play()
			await get_tree().create_timer(1/fps).timeout
			fps-=100.0/(148+result)
			fps=max(fps,1)
		can_spin=true
		spin_finished.emit(result)
		
	else:
		print("cant spin")
