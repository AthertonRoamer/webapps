extends Control
## On-screen joystick. Drives the move_left and move_right actions.

const NO_TOUCH = -1

var touch_index := NO_TOUCH
var knob := Vector2.ZERO  # Offset from the centre, length 0 to 1.


func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and touch_index == NO_TOUCH and get_global_rect().has_point(event.position):
			touch_index = event.index
			_move_knob(event.position)
		elif not event.pressed and event.index == touch_index:
			touch_index = NO_TOUCH
			_set_knob(Vector2.ZERO)
	elif event is InputEventScreenDrag and event.index == touch_index:
		_move_knob(event.position)


func _move_knob(touch_position: Vector2) -> void:
	var offset := touch_position - get_global_rect().get_center()
	_set_knob((offset / (size.x / 2)).limit_length(1.0))


func _set_knob(value: Vector2) -> void:
	knob = value
	_set_action("move_left", -knob.x)
	_set_action("move_right", knob.x)
	queue_redraw()


func _set_action(action: String, strength: float) -> void:
	if strength > 0.2:
		Input.action_press(action, strength)
	else:
		Input.action_release(action)


func _draw() -> void:
	var radius := size.x / 2
	draw_circle(size / 2, radius, Color(0, 0, 0, 0.25))
	draw_circle(size / 2 + knob * radius * 0.6, radius * 0.4, Color(1, 1, 1, 0.7))
