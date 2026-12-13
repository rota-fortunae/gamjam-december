extends RigidBody2D
class_name Enemy

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "Enemy" + str(Time.get_ticks_msec())
	position = Vector2(randi_range(200, 600), 0)
	Gamestate.enemies.append(self)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	linear_velocity = Vector2(0, Gamestate.ENEMY_SPEED) 
	
func suicide():
	Gamestate.enemies.remove_at(Gamestate.enemies.find(self))
	queue_free()

func _on_body_entered(body: Node) -> void:
	if body is Bullet:
		print("asdlfihasleif")
		suicide()
