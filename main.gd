extends Node

const ENEMY = preload("uid://baxlf1h8y60x0")

func _process(delta: float) -> void:
	if GameState.enemies.size() > 0:
		GameState.lowest_enemy = GameState.enemies[0]
		for enemy in GameState.enemies:
			if enemy.position.y > GameState.lowest_enemy.position.y:
				GameState.lowest_enemy = enemy
	else:
		GameState.lowest_enemy = null
		
func _on_timer_timeout() -> void:
	var enemy = ENEMY.instantiate()
	$Enemies.add_child(enemy)
	$Timer.start()
