extends Area2D
class_name Enemy
@export var damage = 5

var rotation_speed = randf_range(0.005,0.01)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "Enemy" + str(Time.get_ticks_msec())
	position = Vector2(randi_range(200, 600), 0)
	GameState.enemies.append(self)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position.y += GameState.ENEMY_SPEED * delta

func _process(delta: float) -> void:
	rotation += rotation_speed

func suicide():
	GameState.enemies.remove_at(GameState.enemies.find(self))
	queue_free()

func _on_body_entered(body: Node) -> void:
	if body is Bullet:
		GameState.enemies_killed += 1
		SFX.play_random([SFX.Id.EXPLOSION_DISTANT1, SFX.Id.EXPLOSION_DISTANT2, SFX.Id.EXPLOSION_DISTANT3])
		suicide()

func _on_area_entered(area: Area2D) -> void:
	print("collided")
	if area is hitbox:
		GameState.health -= damage
		self.get_parent().get_parent().take_damage()
		suicide()
