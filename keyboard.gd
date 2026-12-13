extends Node2D

const TEXTURE_NORMAL := preload("res://assets/keyboard.png")
const TEXTURE_CLICKED := preload("res://assets/keyboard_clicked.png")

const BULLET = preload("uid://divie1byto7sy")

@onready var BULLETS: Node = $"../Bullets"

@onready var key_nodes: Dictionary = {
	"TILDE": [$tilde],
	"1": [$one],
	"2": [$two],
	"3": [$three],
	"4": [$four],
	"5": [$five],
	"6": [$six],
	"7": [$seven],
	"8": [$eight],
	"9": [$nine],
	"0": [$zero],
	"MINUS": [$minus],
	"PLUS": [$plus],
	"DELETE": [$del],
	"TAB": [$tab],
	"Q": [$q],
	"W": [$w],
	"E": [$e],
	"R": [$r],
	"T": [$t],
	"Y": [$y],
	"U": [$u],
	"I": [$i],
	"O": [$o],
	"P": [$p],
	"BRACKETLEFT": [$open_bracket],
	"BRACKETRIGHT": [$close_bracket],
	"BAR": [$bar],
	"CAPSLOCK": [$caps],
	"A": [$a],
	"S": [$s],
	"D": [$d],
	"F": [$f],
	"G": [$g],
	"H": [$h],
	"J": [$j],
	"K": [$k],
	"L": [$l],
	"COLON": [$colon],
	"APOSTROPHE": [$apostrophe],
	"ENTER": [$return],
	"SHIFT": [$shift_left, $shift_right],
	"Z": [$z],
	"X": [$x],
	"C": [$c],
	"V": [$v],
	"B": [$b],
	"N": [$n],
	"M": [$m],
	"LESS": [$angle_left],
	"GREATER": [$angle_right],
	"QUESTION": [$question],
	"SPACE": [$space],
}

func _process(_delta: float) -> void:
	for action: String in key_nodes:
		var nodes: Array = key_nodes[action]
		if Input.is_action_just_pressed(action):
			#SFX.play_random([SFX.Id.KEY_PRESS1, SFX.Id.KEY_PRESS2])
			_set_textures(nodes, TEXTURE_CLICKED)
		if Input.is_action_just_released(action):
			_set_textures(nodes, TEXTURE_NORMAL)
		#	_spawn_bullets(nodes)


func _set_textures(nodes: Array, tex: Texture2D) -> void:
	for node in nodes:
		node.texture = tex
#
#func _spawn_bullets(nodes: Array) -> void:
#	for node in nodes:
#		spawn_bullet(node.global_position)
#
#func spawn_bullet(key_position: Vector2) -> void:
#	var bullet = BULLET.instantiate()
#	bullet.position = key_position
#	bullet.target = Gamestate.lowest_enemy
#	BULLETS.add_child(bullet)
