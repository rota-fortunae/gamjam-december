extends CharacterBody2D
class_name Bullet

var SPEED = 10
@export var target : Enemy = null 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "Bullet" + str(Time.get_ticks_msec())

func _physics_process(delta: float) -> void:
	if target == null:
		queue_free() 
	position.direction_to(target.position)
	velocity = position.direction_to(target.position) * SPEED
	
	move_and_slide()
	
