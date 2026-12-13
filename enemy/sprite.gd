extends AnimatedSprite2D

var sprites: Array[String] = [
	"afton",
	"box",
	"children",
	"jamegamer1",
	"jamegamer2",
	"jamegamer3",
	"karel",
	"large",
	"medium",
	"palmpal",
	"probe",
	"rocket",
	"satellite",
	"ship",
	"small",
	"towerglasser",
]



func _ready() -> void:
	var sprite: String = sprites.pick_random()
	play(sprite)
