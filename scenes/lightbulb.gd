extends Area2D

@onready var highlight_2: Polygon2D = $highlight
@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D
@onready var label: Label = $"../Label2"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	highlight_2.polygon = collision_polygon_2d.polygon
	highlight_2.transform = collision_polygon_2d.transform
	highlight_2.color = Color("ffc8572a")
	highlight_2.hide()
	
	var main = get_tree().current_scene

	if main.lightbulb == 1:
		label.hide()
		print("yes")
	else:
		label.show()
		print("no")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass





func _on_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	highlight_2.hide()

func _on_mouse_entered() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	highlight_2.show()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Click"):
		var main = get_tree().current_scene
		if main.lightbulb == 1:
			var destination = load("res://scenes/arcade_room.tscn")
			main.change_room(destination)
			
			
		else:
			await get_tree().create_timer(2.0).timeout
			var destination = load("res://scenes/room_2.tscn")
			main.change_room(destination)
