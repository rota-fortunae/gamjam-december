extends Node2D
class_name Bullet

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	name = "Bullet" + str(Time.get_ticks_msec())
