extends RigidBody2D
class_name Bullet

@export var target : Enemy = null 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "Bullet" + str(Time.get_ticks_msec())

func _physics_process(delta: float) -> void:
	if target != null:
		position.direction_to(target.position)
		linear_velocity = position.direction_to(target.position) * Gamestate.BULLET_SPEED 
	
func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()
