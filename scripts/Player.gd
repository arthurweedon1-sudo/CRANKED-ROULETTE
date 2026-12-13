extends CharacterBody2D
var cranked=0
var energy_drinks=0
var luck_potions=0
var money_potions=0
var money=100
@export var SPEED: float = 300
var character_direction: Vector2

func _process(delta: float) -> void:
	if cranked==11:
		get_tree().change_scene_to_file("res://scenes/end screen.tscn")
		
func _physics_process(delta: float) -> void:
	character_direction.x=Input.get_axis("left","right")
	character_direction.y=Input.get_axis("up","down")
	character_direction=character_direction.normalized()
	
	if character_direction.x>0:
		$AnimatedSprite2D.flip_h=false
	elif character_direction.x<0:
		$AnimatedSprite2D.flip_h=true
	
	if character_direction:
		velocity=character_direction*SPEED
		if (character_direction.x>0 or character_direction.x<0) and $AnimatedSprite2D.animation!= "walking forwards":
			$AnimatedSprite2D.play("walking sideways")
		elif character_direction.y==1.0 and $AnimatedSprite2D.animation!= "walking forwards":
			$AnimatedSprite2D.play("walking forwards")
	else:
		velocity=velocity.move_toward(Vector2.ZERO, SPEED)
		if $AnimatedSprite2D.animation!="idle":
			$AnimatedSprite2D.animation="idle"
	move_and_slide()
