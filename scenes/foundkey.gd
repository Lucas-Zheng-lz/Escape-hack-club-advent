extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()

func show_key():
	show()
	get_tree().current_scene.lightbulb = 1

func _input(event):
	if not visible:
		return
	
	if event is InputEventKey or event is InputEventMouseButton:
		if event.pressed and not event.is_echo():
			hide()
			
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
