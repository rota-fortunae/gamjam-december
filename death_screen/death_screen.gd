extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameState.health = 100
	GameState.enemies = []
	GameState.lowest_enemy = null
	GameState.enemies_killed = 0
	$Score.text = "u killed " + str(GameState.enemies_killed) + " enemies! gud job."

func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("uid://8qm8secghni3")

func _on_restart_button_pressed() -> void:
	get_tree().change_scene_to_file("uid://bpglkvxcgxpra")
