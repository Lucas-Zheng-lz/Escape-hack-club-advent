extends Area2D

@onready var highlight: Polygon2D = $Highlight
@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D
var destination: PackedScene = load("res://scenes/starting_room.tscn")
var destination2: PackedScene = load("res://scenes/room_2.tscn")
var destination3: PackedScene = load("res://scenes/room_3.tscn")
var destination4: PackedScene = load("res://scenes/room_4.tscn")
@onready var BackButtonsss: Control = $"../BackButtonsss"
@onready var main = get_tree().current_scene

var visibilitys: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	highlight.polygon = collision_polygon_2d.polygon
	highlight.transform = collision_polygon_2d.transform
	highlight.color = Color("ffffff64")
	highlight.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	highlight.hide()



func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if ! visibilitys:
		return
		
	if event.is_action_pressed("Click"):
		print("Test Click")
		
		var current_room = main.rooms.get_child(0)
		if current_room.scene_file_path == "res://scenes/room_2.tscn":
			highlight.hide()
			get_tree().current_scene.change_room(destination)
		
		if current_room.scene_file_path == "res://scenes/room_3.tscn" or "res://scenes/room_4.tscn":
			highlight.hide()
			get_tree().current_scene.change_room(destination2)
			
		if current_room.scene_file_path == "res://scenes/arcade_room.tscn":
			highlight.hide()
			get_tree().current_scene.change_room(destination3)
			
		if current_room.scene_file_path == "res://scenes/lastroom.tscn":
			highlight.hide()
			get_tree().current_scene.change_room(destination4)
		


func _on_mouse_entered() -> void:
	if ! visibilitys:
		return
	
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	highlight.show()
	BackButtonsss.show_button()
