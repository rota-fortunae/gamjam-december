extends LineEdit


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	grab_focus.call_deferred()

func _gui_input(event: InputEvent) -> void: #turn space into enter
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_SPACE:
			text_submitted.emit(text)
			accept_event()
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	grab_focus.call_deferred()

func _on_text_submitted(new_text: String) -> void:
	clear()
