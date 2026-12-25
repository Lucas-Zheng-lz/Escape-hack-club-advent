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
		
		highlight.hide()
		
		if get_tree().current_scene.dialogueoption == 0:
			get_tree().current_scene.show_dialogue(
				"Aly",
				[
					"Hello! Welcome to HackClub Advent HQ on a budget!",
					"Wait what? You want to escape?",
					"Well if you want to escape go find the other guys in the meeting room. They have the key!",
					"There might be a few obstacles in the way.",
					"You'll need a key and passcode to leave.",
					"I don't recall where those are so, so good luck!"
				]
				
		)
		else:
			get_tree().current_scene.show_dialogue(
				"Aly",
				[
					"Uhhhh. Did NormalPerson really sell me out",
					"Ok FINE",
					"Here's the key out of this place",
					"It's just...",
					"I really wanted to spend some more time with you.... :cry: :sadge:"
				]
		)
			var main = get_tree().current_scene
			await main.dialoguescene.dialogue_finished
			
			get_tree().current_scene.master_key()
