extends Area2D
class_name Enemy
@export var damage = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "Enemy" + str(Time.get_ticks_msec())
	position = Vector2(randi_range(200, 600), 0)
	GameState.enemies.append(self)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position.y += GameState.ENEMY_SPEED * delta 
	
func suicide():
	GameState.enemies.remove_at(GameState.enemies.find(self))
	queue_free()

func _on_body_entered(body: Node) -> void:
	if body is Bullet:
		GameState.enemies_killed += 1
		suicide()

func _on_area_entered(area: Area2D) -> void:
	print("collided")
	if area is hitbox:
		GameState.health -= damage
		suicide()
