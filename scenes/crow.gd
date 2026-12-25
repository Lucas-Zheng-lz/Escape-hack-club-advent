extends Area2D

@onready var highlight_2: Polygon2D = $"Highlight3"
@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	highlight_2.polygon = collision_polygon_2d.polygon
	highlight_2.transform = collision_polygon_2d.transform
	highlight_2.color = Color("ffc8572a")
	highlight_2.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass





func _on_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	highlight_2.hide()



func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Click"):
		print("Test Click")
		
		highlight_2.hide()
		get_tree().current_scene.show_polaroid4()


func _on_mouse_entered() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	highlight_2.show()
