extends Camera2D

func shake_camera() -> void:
	var tween: Tween = create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_ELASTIC)
	tween.tween_property(self, "position", Vector2(400 + randi_range(-10, 10), 200 + randi_range(-10, 10)), 0.1)
	await tween.finished
	tween.stop()
	tween.tween_property(self, "position", Vector2(400, 200), 0.1)
