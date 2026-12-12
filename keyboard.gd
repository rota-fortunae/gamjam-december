extends Node2D

const TEXTURE_NORMAL := preload("res://assets/keyboard.png")
const TEXTURE_CLICKED := preload("res://assets/keyboard_clicked.png")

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
			_set_textures(nodes, TEXTURE_CLICKED)
		if Input.is_action_just_released(action):
			_set_textures(nodes, TEXTURE_NORMAL)


func _set_textures(nodes: Array, tex: Texture2D) -> void:
	for node in nodes:
		node.texture = tex
const ENEMY = preload("uid://baxlf1h8y60x0")
