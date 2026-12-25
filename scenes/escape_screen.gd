extends Control

@onready var buttons: Control = $Buttons
var code = "1298"
var entered_code = ""
var destination: PackedScene = load("res://scenes/escapeddd.tscn")


func _ready():
	show()

	for button in buttons.get_children():
		button.color.a = 0.0


func _input(event):
	if not visible:
		return

	if event.is_action_pressed("Click"):
		for button in buttons.get_children():
			if Geometry2D.is_point_in_polygon(
				button.get_local_mouse_position() - button.offset,
				button.polygon
			):
				var number = int(str(button.name).trim_prefix("button"))
				enter_number(number)
				get_viewport().set_input_as_handled()
				return


func enter_number(number):
	entered_code += str(number)
	print(entered_code)

	if entered_code.length() == 4:
		if entered_code == code and get_tree().current_scene.Aly_dialogue_complete == true:
			hide()
			get_tree().current_scene.change_room(destination)
		else:
			get_tree().current_scene.incorrect()
			entered_code = ""

		entered_code = ""
		
func _process(delta: float) -> void:
	if not visible:
		return

	for button in buttons.get_children():
		if Geometry2D.is_point_in_polygon(
			button.get_local_mouse_position() - button.offset,
			button.polygon
		):
			button.color = Color("ffc8572a")
		else:
			button.color.a = 0.0
