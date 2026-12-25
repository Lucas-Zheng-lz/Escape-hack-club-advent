extends Area2D

@onready var highlight: Polygon2D = $Highlight4
@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D
var destination: PackedScene = load("res://scenes/escape_screen.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	highlight.polygon = collision_polygon_2d.polygon
	highlight.transform = collision_polygon_2d.transform
	highlight.color = Color("ffc8572a")
	highlight.hide()
	collision_polygon_2d.hide()
	hide()
	var main = get_tree().current_scene
	collision_polygon_2d.set_deferred("disabled", true)
	
	if main.starting_room_changed:
		highlight.show()
		collision_polygon_2d.show()
		show()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	highlight.hide()



func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Click"):
		print("Test Click")
		
		
		highlight.hide()
		get_tree().current_scene.change_room(destination)


func _on_mouse_entered() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	highlight.show()
