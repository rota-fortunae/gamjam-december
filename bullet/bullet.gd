extends RigidBody2D
class_name Bullet

@export var target : Enemy = null 
@export var text = "ERROR"
var rotation_direction = -1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "Bullet" + str(Time.get_ticks_msec())
	rotation_direction = [-1,1].pick_random()
	$Node2D/Label.text = text
	

func _physics_process(delta: float) -> void:
	if target != null:
		position.direction_to(target.position)
		linear_velocity = position.direction_to(target.position) * GameState.BULLET_SPEED 
	if linear_velocity == Vector2(0,0): 
		linear_velocity = Vector2(0,-1) * GameState.BULLET_SPEED
	$Node2D.rotation += 20*delta*rotation_direction
	

func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()
