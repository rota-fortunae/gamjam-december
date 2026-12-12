extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("TILDE"):
		$tilde.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("TILDE"):
		$tilde.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("1"):
		$one.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("1"):
		$one.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("2"):
		$two.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("2"):
		$two.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("3"):
		$three.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("3"):
		$three.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("4"):
		$four.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("4"):
		$four.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("5"):
		$five.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("5"):
		$five.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("6"):
		$six.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("6"):
		$six.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("7"):
		$seven.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("7"):
		$seven.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("8"):
		$eight.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("8"):
		$eight.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("9"):
		$nine.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("9"):
		$nine.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("0"):
		$zero.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("0"):
		$zero.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("MINUS"):
		$minus.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("MINUS"):
		$minus.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("PLUS"):
		$plus.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("PLUS"):
		$plus.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("DELETE"):
		$del.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("DELETE"):
		$del.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("TAB"):
		$tab.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("TAB"):
		$tab.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("Q"):
		$q.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("Q"):
		$q.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("W"):
		$w.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("W"):
		$w.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("E"):
		$e.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("E"):
		$e.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("R"):
		$r.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("R"):
		$r.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("T"):
		$t.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("T"):
		$t.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("Y"):
		$y.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("Y"):
		$y.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("U"):
		$u.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("U"):
		$u.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("I"):
		$i.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("I"):
		$i.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("O"):
		$o.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("O"):
		$o.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("P"):
		$p.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("P"):
		$p.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("BRACKETLEFT"):
		$open_bracket.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("BRACKETLEFT"):
		$open_bracket.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("BRACKETRIGHT"):
		$close_bracket.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("BRACKETRIGHT"):
		$close_bracket.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("BAR"):
		$bar.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("BAR"):
		$bar.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("CAPSLOCK"):
		$caps.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("CAPSLOCK"):
		$caps.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("A"):
		$a.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("A"):
		$a.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("S"):
		$s.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("S"):
		$s.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("D"):
		$d.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("D"):
		$d.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("F"):
		$f.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("F"):
		$f.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("G"):
		$g.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("G"):
		$g.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("H"):
		$h.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("H"):
		$h.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("J"):
		$j.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("J"):
		$j.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("K"):
		$k.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("K"):
		$k.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("L"):
		$l.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("L"):
		$l.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("COLON"):
		$colon.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("COLON"):
		$colon.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("APOSTROPHE"):
		$apostrophe.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("APOSTROPHE"):
		$apostrophe.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("ENTER"):
		$return.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("ENTER"):
		$return.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("SHIFT"):
		$shift_left.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("SHIFT"):
		$shift_left.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("Z"):
		$z.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("Z"):
		$z.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("X"):
		$x.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("X"):
		$x.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("C"):
		$c.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("C"):
		$c.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("V"):
		$v.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("V"):
		$v.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("B"):
		$b.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("B"):
		$b.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("N"):
		$n.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("N"):
		$n.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("M"):
		$m.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("M"):
		$m.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("LESS"):
		$angle_left.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("LESS"):
		$angle_left.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("GREATER"):
		$angle_right.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("GREATER"):
		$angle_right.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("QUESTION"):
		$question.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("QUESTION"):
		$question.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("SHIFT"):
		$shift_right.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("SHIFT"):
		$shift_right.texture = load("res://assets/keyboard.png")
	if Input.is_action_just_pressed("SPACE"):
		$space.texture = load("res://assets/keyboard_clicked.png")
	if Input.is_action_just_released("SPACE"):
		$space.texture = load("res://assets/keyboard.png")
