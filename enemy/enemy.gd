extends Area2D
class_name Enemy
@export var damage = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "Enemy" + str(Time.get_ticks_msec())
	position = Vector2(randi_range(200, 600), 0)
	Gamestate.enemies.append(self)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position.y += Gamestate.ENEMY_SPEED * delta 
	
func suicide():
	Gamestate.enemies.remove_at(Gamestate.enemies.find(self))
	queue_free()

func _on_body_entered(body: Node) -> void:
	if body is Bullet:
		suicide()

func _on_area_entered(area: Area2D) -> void:
	print("collided")
	if area is hitbox:
		Gamestate.health -= damage
		suicide()
