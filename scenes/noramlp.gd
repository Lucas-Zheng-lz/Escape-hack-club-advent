extends Area2D

@onready var highlight: Polygon2D = $Highlight
@onready var collision_polygon_2d: CollisionPolygon2D = $CollisionPolygon2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	highlight.polygon = collision_polygon_2d.polygon
	highlight.transform = collision_polygon_2d.transform
	highlight.color = Color("ffc8572a")
	highlight.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_mouse_entered() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	highlight.show()



func _on_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	highlight.hide()



func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Click"):
		print("Test Click")
		var main = get_tree().current_scene
		main.starting_room_changed = true
		get_tree().current_scene.dialogueoption = 1
		highlight.hide()
		get_tree().current_scene.show_dialogue(
			"NormalPerson",
			[
				"Who are you?",
				"Why are you here?",
				"You need a key to escape?",
				"We don't have it, Aly must've lied to you. He probably has it.",
				"Go back and ask him.",
				"I'll open the escape latch in Aly's room for you.",
				"Btw we just finished HackClub Advent. Uhhh, the reviewing is going great!",
				"We only got a 10 left to review. Just ignore what's look behind me."
			],
			
		)
