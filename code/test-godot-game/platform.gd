@tool
extends StaticBody2D
## A solid rectangle. Set its size in the Inspector.

@export var size := Vector2(200, 30):
	set(value):
		size = value
		if is_node_ready():
			_update_size()


func _ready() -> void:
	_update_size()


func _update_size() -> void:
	var shape := RectangleShape2D.new()
	shape.size = size
	$CollisionShape2D.shape = shape
	$ColorRect.size = size
	$ColorRect.position = -size / 2
