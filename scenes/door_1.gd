extends Area2D

@onready var highlight: Polygon2D = $Highlight
@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D
var destination: PackedScene = load("res://scenes/room_3.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	highlight.polygon = collision_polygon_2d.polygon
	highlight.transform = collision_polygon_2d.transform
	highlight.color = Color("ffc8572a")
	highlight.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	highlight.hide()



func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Click"):
		print("Test Click")
		
		
		var main = get_tree().current_scene
		if main.key == 1:
			highlight.hide()
			get_tree().current_scene.change_room(destination)
		else:
			get_tree().current_scene.show_need()


func _on_mouse_entered() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	highlight.show()


func _on_drawer_3_mouse_entered() -> void:
	pass # Replace with function body.
