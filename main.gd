extends Node

const ENEMY = preload("uid://baxlf1h8y60x0")

func _process(delta: float) -> void:
	if Gamestate.enemies.size() > 0:
		Gamestate.lowest_enemy = Gamestate.enemies[0]
		for enemy in Gamestate.enemies:
			if enemy.position.y > Gamestate.lowest_enemy.position.y:
				Gamestate.lowest_enemy = enemy
	else:
		Gamestate.lowest_enemy = null
		
func _on_timer_timeout() -> void:
	var enemy = ENEMY.instantiate()
	$Enemies.add_child(enemy)
	$Timer.start()
