extends Control
## On-screen button. Drives the jump action.

const NO_TOUCH = -1

var touch_index := NO_TOUCH


func _input(event: InputEvent) -> void:
	if not event is InputEventScreenTouch:
		return
	if event.pressed and touch_index == NO_TOUCH and get_global_rect().has_point(event.position):
		touch_index = event.index
		Input.action_press("jump")
		queue_redraw()
	elif not event.pressed and event.index == touch_index:
		touch_index = NO_TOUCH
		Input.action_release("jump")
		queue_redraw()


func _draw() -> void:
	var alpha := 0.25 if touch_index == NO_TOUCH else 0.5
	draw_circle(size / 2, size.x / 2, Color(0, 0, 0, alpha))
