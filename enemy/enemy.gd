extends Node2D 
class_name Enemy

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "Enemy" + str(Time.get_ticks_msec())
	position = Vector2(randi_range(0, 800), -220)
	GameState.enemies.append(self)
	print(GameState.enemies)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position.y += GameState.ENEMY_SPEED * delta
	
func suicide():
	GameState.enemies.remove_at(GameState.enemies.find(self))
	queue_free()
