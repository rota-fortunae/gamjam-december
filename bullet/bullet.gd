extends RigidBody2D
class_name Bullet

@export var target : Enemy = null 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "Bullet" + str(Time.get_ticks_msec())

func _physics_process(delta: float) -> void:
	if target == null:
		queue_free() 
	else:
		position.direction_to(target.position)
		linear_velocity = position.direction_to(target.position) * Gamestate.BULLET_SPEED 
	
